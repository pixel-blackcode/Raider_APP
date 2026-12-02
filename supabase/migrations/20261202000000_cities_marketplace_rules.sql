-- =============================================================================
-- Rider Group — Migration 0027 : villes de la RDC et règles de vente
-- -----------------------------------------------------------------------------
-- D-74 : liste des villes de la RDC ; chaque ville saisie (profil, balade,
--   club, événement, annonce, boutique) est rattachée à sa forme officielle
--   (« Kin », « kinshasa » → « Kinshasa ») pour pouvoir filtrer par ville.
--   Une ville hors liste reste acceptée telle quelle (« Autre ville »).
-- D-75 : vente par un motard NON vérifié : pas de moto, compte d'au moins
--   7 jours, 5 nouvelles annonces au plus sur 7 jours glissants. Une annonce
--   signalée par 3 motards différents est masquée en attendant l'équipe.
-- =============================================================================

create table public.cities (
  name     text primary key,
  province text not null,
  sort     integer not null
);
alter table public.cities enable row level security;
revoke all on public.cities from anon, authenticated;
grant select on public.cities to authenticated;
create policy "cities: lisibles par les motards" on public.cities for select to authenticated using (true);

insert into public.cities (name, province, sort) values
  ('Kinshasa', 'Kinshasa', 1), ('Lubumbashi', 'Haut-Katanga', 2), ('Mbuji-Mayi', 'Kasaï-Oriental', 3),
  ('Kananga', 'Kasaï-Central', 4), ('Kisangani', 'Tshopo', 5), ('Goma', 'Nord-Kivu', 6),
  ('Bukavu', 'Sud-Kivu', 7), ('Kolwezi', 'Lualaba', 8), ('Likasi', 'Haut-Katanga', 9),
  ('Matadi', 'Kongo-Central', 10), ('Boma', 'Kongo-Central', 11), ('Muanda', 'Kongo-Central', 12),
  ('Mbandaka', 'Équateur', 13), ('Kikwit', 'Kwilu', 14), ('Bandundu', 'Kwilu', 15),
  ('Tshikapa', 'Kasaï', 16), ('Uvira', 'Sud-Kivu', 17), ('Butembo', 'Nord-Kivu', 18),
  ('Beni', 'Nord-Kivu', 19), ('Bunia', 'Ituri', 20), ('Kalemie', 'Tanganyika', 21),
  ('Kindu', 'Maniema', 22), ('Kamina', 'Haut-Lomami', 23), ('Mwene-Ditu', 'Lomami', 24),
  ('Kabinda', 'Lomami', 25), ('Lusambo', 'Sankuru', 26), ('Isiro', 'Haut-Uele', 27),
  ('Buta', 'Bas-Uele', 28), ('Gbadolite', 'Nord-Ubangi', 29), ('Gemena', 'Sud-Ubangi', 30),
  ('Zongo', 'Sud-Ubangi', 31), ('Lisala', 'Mongala', 32), ('Boende', 'Tshuapa', 33),
  ('Inongo', 'Mai-Ndombe', 34), ('Kenge', 'Kwango', 35), ('Kipushi', 'Haut-Katanga', 36);

-- Clé de comparaison : minuscules, sans accents ni espaces ni tirets.
create or replace function private.city_key(p_city text)
returns text
language sql
immutable
security definer
set search_path = ''
as $$
  select regexp_replace(private.fold(p_city), '[^a-z]', '', 'g');
$$;
revoke all on function private.city_key(text) from public, anon, authenticated;

-- Forme officielle d'une ville ; sinon le texte saisi (espaces retirés).
create or replace function private.normalize_city(p_city text)
returns text
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(
    (select c.name from public.cities c where private.city_key(c.name) = private.city_key(p_city)),
    case private.city_key(p_city)
      when 'kin' then 'Kinshasa'
      when 'kinlabelle' then 'Kinshasa'
      when 'kinsasa' then 'Kinshasa'
      when 'lushi' then 'Lubumbashi'
      when 'lubum' then 'Lubumbashi'
      when 'lubumbachi' then 'Lubumbashi'
      when 'mbujimai' then 'Mbuji-Mayi'
      when 'mbujimayi' then 'Mbuji-Mayi'
      when 'mwenditu' then 'Mwene-Ditu'
      when 'moanda' then 'Muanda'
      when 'kisanga' then 'Kisangani'
    end,
    nullif(regexp_replace(btrim(p_city), '\s+', ' ', 'g'), ''));
$$;
revoke all on function private.normalize_city(text) from public, anon, authenticated;

create or replace function private.normalize_city_column()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.city is not null then
    new.city := private.normalize_city(new.city);
  end if;
  return new;
end;
$$;
revoke all on function private.normalize_city_column() from public, anon, authenticated;

do $$
declare
  t text;
begin
  foreach t in array array['profiles', 'rides', 'clubs', 'events', 'listings', 'shops'] loop
    execute format('create trigger %I before insert or update of city on public.%I
                      for each row execute function private.normalize_city_column()',
                   t || '_normalize_city', t);
    -- Villes déjà saisies (déclenche la même normalisation).
    execute format('update public.%I set city = city
                     where city is not null and city is distinct from private.normalize_city(city)', t);
  end loop;
end;
$$;

-- -----------------------------------------------------------------------------
-- Règles de vente pour les motards non vérifiés
-- -----------------------------------------------------------------------------
create or replace function private.check_listing_rules()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := (select auth.uid());
begin
  -- Seules les actions du vendeur lui-même sont contrôlées (pas l'équipe).
  if uid is null or uid <> new.seller_id or private.is_verified_rider(uid) then
    return new;
  end if;
  if new.category = 'motorcycle'
     and (tg_op = 'INSERT' or old.category is distinct from 'motorcycle') then
    raise exception 'verification_required' using errcode = 'P0001';
  end if;
  if tg_op = 'INSERT' then
    if (select created_at from public.profiles where id = uid) > now() - interval '7 days' then
      raise exception 'account_too_new' using errcode = 'P0001';
    end if;
    if (select count(*) from public.listings
         where seller_id = uid and created_at > now() - interval '7 days') >= 5 then
      raise exception 'weekly_listing_limit' using errcode = 'P0001';
    end if;
  end if;
  return new;
end;
$$;
revoke all on function private.check_listing_rules() from public, anon;
grant execute on function private.check_listing_rules() to authenticated;
create trigger listings_rules before insert or update of category on public.listings
  for each row execute function private.check_listing_rules();

-- Annonce signalée par 3 motards différents : masquée en attendant l'équipe.
create or replace function private.auto_hide_reported_listing()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.target_type = 'listing'
     and (select count(distinct reporter_id) from public.content_reports
           where target_type = 'listing' and target_id = new.target_id and status = 'open') >= 3 then
    update public.listings
       set moderation = 'hidden'
     where id = new.target_id and moderation = 'visible';
  end if;
  return null;
end;
$$;
revoke all on function private.auto_hide_reported_listing() from public, anon, authenticated;
create trigger content_reports_auto_hide after insert on public.content_reports
  for each row execute function private.auto_hide_reported_listing();
