-- =============================================================================
-- Rider Group — Migration 0028 : communes, balades expirées, photos en message
-- -----------------------------------------------------------------------------
-- D-76 : les communes (Limete, Gombe, Ngaliema…) sont rattachées à leur ville
--   (Kinshasa) pour le filtre par ville.
-- D-77 : une balade publiée ou verrouillée qui n'a PAS été démarrée devient
--   « expirée » le lendemain de sa date prévue (heure de sa ville) ; une
--   balade démarrée reste en cours, même sur plusieurs jours. L'organisateur
--   est prévenu.
-- D-78 : photos dans les conversations (privées, de groupe, de balade),
--   visibles des seuls membres de la conversation.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Communes et variantes → ville
-- -----------------------------------------------------------------------------
create table public.city_aliases (
  alias text primary key,         -- clé de comparaison (private.city_key)
  city  text not null references public.cities (name) on update cascade
);
alter table public.city_aliases enable row level security;
revoke all on public.city_aliases from anon, authenticated;
grant select on public.city_aliases to authenticated;
create policy "city_aliases: lisibles par les motards"
  on public.city_aliases for select to authenticated using (true);

insert into public.city_aliases (alias, city)
select private.city_key(a), c from (values
  -- Variantes déjà connues
  ('Kin', 'Kinshasa'), ('Kin la belle', 'Kinshasa'), ('Kinsasa', 'Kinshasa'),
  ('Lushi', 'Lubumbashi'), ('Lubum', 'Lubumbashi'), ('Lubumbachi', 'Lubumbashi'),
  ('Mbujimai', 'Mbuji-Mayi'), ('Mwene Ditu', 'Mwene-Ditu'), ('Mwenditu', 'Mwene-Ditu'),
  ('Moanda', 'Muanda'), ('Kisanga', 'Kisangani'),
  -- Les 24 communes de Kinshasa
  ('Bandalungwa', 'Kinshasa'), ('Barumbu', 'Kinshasa'), ('Bumbu', 'Kinshasa'),
  ('Gombe', 'Kinshasa'), ('Kalamu', 'Kinshasa'), ('Kasa-Vubu', 'Kinshasa'),
  ('Kimbanseke', 'Kinshasa'), ('Kintambo', 'Kinshasa'), ('Kisenso', 'Kinshasa'),
  ('Lemba', 'Kinshasa'), ('Limete', 'Kinshasa'), ('Lingwala', 'Kinshasa'),
  ('Makala', 'Kinshasa'), ('Maluku', 'Kinshasa'), ('Masina', 'Kinshasa'),
  ('Matete', 'Kinshasa'), ('Mont-Ngafula', 'Kinshasa'), ('Ndjili', 'Kinshasa'),
  ('N''Djili', 'Kinshasa'), ('Ngaba', 'Kinshasa'), ('Ngaliema', 'Kinshasa'),
  ('Ngiri-Ngiri', 'Kinshasa'), ('Nsele', 'Kinshasa'), ('Selembao', 'Kinshasa'),
  ('Bandal', 'Kinshasa'), ('Binza', 'Kinshasa'), ('Kingabwa', 'Kinshasa'),
  -- Lubumbashi
  ('Kampemba', 'Lubumbashi'), ('Katuba', 'Lubumbashi'), ('Kenya', 'Lubumbashi'),
  ('Kamalondo', 'Lubumbashi'), ('Rwashi', 'Lubumbashi'), ('Ruashi', 'Lubumbashi'),
  ('Annexe', 'Lubumbashi'),
  -- Goma, Bukavu
  ('Karisimbi', 'Goma'), ('Ibanda', 'Bukavu'), ('Kadutu', 'Bukavu'), ('Bagira', 'Bukavu'),
  -- Kisangani
  ('Makiso', 'Kisangani'), ('Mangobo', 'Kisangani'), ('Kabondo', 'Kisangani'),
  ('Lubunga', 'Kisangani'),
  -- Mbuji-Mayi
  ('Bipemba', 'Mbuji-Mayi'), ('Dibindi', 'Mbuji-Mayi'), ('Diulu', 'Mbuji-Mayi'),
  ('Kanshi', 'Mbuji-Mayi'), ('Muya', 'Mbuji-Mayi'),
  -- Kananga
  ('Katoka', 'Kananga'), ('Lukonga', 'Kananga'), ('Ndesha', 'Kananga'), ('Nganza', 'Kananga'),
  -- Matadi, Kolwezi
  ('Mvuzi', 'Matadi'), ('Nzanza', 'Matadi'), ('Dilala', 'Kolwezi'), ('Manika', 'Kolwezi')
) v(a, c)
on conflict (alias) do nothing;

create or replace function private.normalize_city(p_city text)
returns text
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(
    (select c.name from public.cities c where private.city_key(c.name) = private.city_key(p_city)),
    (select a.city from public.city_aliases a where a.alias = private.city_key(p_city)),
    nullif(regexp_replace(btrim(p_city), '\s+', ' ', 'g'), ''));
$$;
revoke all on function private.normalize_city(text) from public, anon, authenticated;

do $$
declare
  t text;
begin
  foreach t in array array['profiles', 'rides', 'clubs', 'events', 'listings', 'shops'] loop
    execute format('update public.%I set city = city
                     where city is not null and city is distinct from private.normalize_city(city)', t);
  end loop;
end;
$$;

-- -----------------------------------------------------------------------------
-- Balades expirées
-- -----------------------------------------------------------------------------
alter type public.ride_status add value if not exists 'expired';

-- Une balade terminale ne se modifie plus (expirée comprise).
create or replace function private.guard_ride_update()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if current_user <> 'authenticated' then
    return new;
  end if;

  if old.status::text in ('in_progress', 'finished', 'cancelled', 'expired') then
    raise exception 'ride_not_editable' using errcode = 'P0001';
  end if;
  if new.max_participants is not null and new.max_participants < old.participant_count then
    raise exception 'capacity_below_participants' using errcode = 'P0001';
  end if;
  if old.status in ('published', 'locked')
     and new.starts_at is distinct from old.starts_at
     and new.starts_at <= now() then
    raise exception 'start_in_past' using errcode = 'P0001';
  end if;
  if new.timezone is distinct from old.timezone
     and not exists (select 1 from pg_catalog.pg_timezone_names where name = new.timezone) then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  return new;
end;
$$;

-- Lendemain de la date prévue, jamais démarrée : expirée (tâche horaire).
create or replace function private.expire_rides()
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  r record;
  n integer := 0;
begin
  for r in
    update public.rides
       set status = 'expired'::text::public.ride_status, joins_locked = false, updated_at = now()
     where status::text in ('published', 'locked')
       and (starts_at at time zone timezone)::date < (now() at time zone timezone)::date
    returning id, organizer_id, title, starts_at
  loop
    perform private.notify(r.organizer_id, 'ride_expired', null, r.id,
      p_data => jsonb_build_object('title', r.title, 'starts_at', r.starts_at));
    n := n + 1;
  end loop;
  return n;
end;
$$;
revoke all on function private.expire_rides() from public, anon, authenticated;

do $$
begin
  if exists (select 1 from pg_extension where extname = 'pg_cron') then
    perform cron.schedule('rider-expire-rides', '7 * * * *', 'select private.expire_rides()');
  end if;
end;
$$;

-- -----------------------------------------------------------------------------
-- Photos dans les conversations
-- -----------------------------------------------------------------------------
alter table public.messages add column media_path text
  check (media_path is null or media_path like conversation_id::text || '/%');

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('message-media', 'message-media', false, 5242880, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do update
  set public = excluded.public,
      file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

create policy "message-media: membres de la conversation"
  on storage.objects for select to authenticated
  using (bucket_id = 'message-media'
         and private.can_access_conversation(private.try_uuid((storage.foldername(name))[1])));
create policy "message-media: envoi par un membre"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'message-media'
              and private.can_access_conversation(private.try_uuid((storage.foldername(name))[1])));
create policy "message-media: suppression par l'expéditeur"
  on storage.objects for delete to authenticated
  using (bucket_id = 'message-media' and owner_id = (select auth.uid())::text);

drop function public.send_message(uuid, text, uuid);
create or replace function public.send_message(
  p_conversation_id uuid, p_body text, p_client_ref uuid, p_media_path text default null
)
returns public.messages
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := private.require_user();
  existing public.messages;
  created public.messages;
  conv public.conversations;
  v_body text := btrim(coalesce(p_body, ''));
begin
  if p_client_ref is null or char_length(v_body) > 2000
     or (v_body = '' and p_media_path is null) then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  select * into existing from public.messages where sender_id = uid and client_ref = p_client_ref;
  if found then
    return existing;
  end if;
  select * into conv from public.conversations where id = p_conversation_id;
  if not found or not private.can_access_conversation(p_conversation_id) then
    raise exception 'conversation_not_found' using errcode = 'P0001';
  end if;
  if p_media_path is not null and (
       p_media_path not like conv.id::text || '/%'
       or not exists (select 1 from storage.objects o
                       where o.bucket_id = 'message-media' and o.name = p_media_path)) then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  if conv.kind = 'direct' and exists (
       select 1 from public.conversation_members m
        where m.conversation_id = conv.id and m.user_id <> uid
          and private.is_blocked_between(uid, m.user_id)) then
    raise exception 'blocked' using errcode = 'P0001';
  end if;
  if (select count(*) from public.messages
       where sender_id = uid and created_at > now() - interval '1 minute') >= 30 then
    raise exception 'rate_limited' using errcode = 'P0001';
  end if;
  insert into public.messages (conversation_id, sender_id, body, client_ref, media_path)
  values (conv.id, uid, v_body, p_client_ref, p_media_path)
  returning * into created;
  update public.conversations set last_message_at = created.created_at where id = conv.id;
  insert into public.conversation_members (conversation_id, user_id, last_read_at)
  values (conv.id, uid, created.created_at)
  on conflict (conversation_id, user_id) do update set last_read_at = excluded.last_read_at;
  return created;
end;
$$;

-- Supprimer un message efface aussi le lien vers sa photo (retourne le fichier).
drop function public.delete_message(uuid);
create or replace function public.delete_message(p_message_id uuid)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := private.require_user();
  old_path text;
begin
  select media_path into old_path from public.messages
   where id = p_message_id and sender_id = uid and deleted_at is null;
  update public.messages set body = '', media_path = null, deleted_at = now()
   where id = p_message_id and sender_id = uid and deleted_at is null;
  if not found then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  return old_path;
end;
$$;

drop function public.conversation_messages(uuid, timestamptz, integer);
create or replace function public.conversation_messages(
  p_conversation_id uuid, p_before timestamptz default null, p_limit integer default 50
)
returns table (
  id uuid,
  conversation_id uuid,
  sender_id uuid,
  sender_name text,
  body text,
  client_ref uuid,
  moderation public.moderation_state,
  created_at timestamptz,
  deleted_at timestamptz,
  media_path text,
  sender_avatar text
)
language sql
stable
security definer
set search_path = ''
as $$
  select * from (
    select m.id, m.conversation_id, m.sender_id, p.display_name, m.body, m.client_ref,
           m.moderation, m.created_at, m.deleted_at, m.media_path,
           case when private.can_view_avatar(p.id) then p.avatar_path end
      from public.messages m
      left join public.profiles p on p.id = m.sender_id
     where m.conversation_id = p_conversation_id
       and private.can_access_conversation(p_conversation_id)
       and (m.sender_id = (select auth.uid())
            or (m.moderation = 'visible'
                and (m.sender_id is null
                     or not private.is_blocked_between(m.sender_id, (select auth.uid())))))
       and (p_before is null or m.created_at < p_before)
     order by m.created_at desc
     limit least(greatest(coalesce(p_limit, 50), 1), 200)
  ) t order by t.created_at;
$$;

-- Boîte de réception : + photo de la balade et aperçu « Photo ».
drop function public.my_conversations();
create or replace function public.my_conversations()
returns table (
  id uuid,
  kind public.conversation_kind,
  title text,
  ride_id uuid,
  other_user_id uuid,
  other_avatar text,
  last_message text,
  last_message_at timestamptz,
  unread_count integer,
  blocked boolean,
  ride_cover text,
  last_is_photo boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  with mine as (
    select c.* from public.conversations c
     where exists (select 1 from public.conversation_members m
                    where m.conversation_id = c.id and m.user_id = (select auth.uid()))
       and private.can_access_conversation(c.id)
  ), other as (
    select distinct on (m.conversation_id) m.conversation_id, m.user_id
      from public.conversation_members m
      join mine c on c.id = m.conversation_id and c.kind = 'direct'
     where m.user_id <> (select auth.uid())
  ), last as (
    select distinct on (m.conversation_id) m.conversation_id, m.body, m.deleted_at, m.media_path
      from public.messages m
      join mine c on c.id = m.conversation_id
     where m.moderation = 'visible'
       and (m.sender_id is null or not private.is_blocked_between(m.sender_id, (select auth.uid())))
     order by m.conversation_id, m.created_at desc
  )
  select c.id, c.kind,
         case c.kind
           when 'group' then c.title
           when 'ride' then (select r.title from public.rides r where r.id = c.ride_id)
           else (select p.display_name from public.profiles p where p.id = o.user_id)
         end,
         c.ride_id, o.user_id,
         (select case when private.can_view_avatar(p.id) then p.avatar_path end
            from public.profiles p where p.id = o.user_id),
         case when l.deleted_at is not null then null else nullif(left(l.body, 120), '') end,
         c.last_message_at,
         (select count(*)::integer from public.messages m
           where m.conversation_id = c.id
             and m.sender_id is distinct from (select auth.uid())
             and m.moderation = 'visible'
             and m.created_at > coalesce(
               (select cm.last_read_at from public.conversation_members cm
                 where cm.conversation_id = c.id and cm.user_id = (select auth.uid())),
               '-infinity'::timestamptz)),
         coalesce(o.user_id is not null and private.is_blocked_between(o.user_id, (select auth.uid())), false),
         (select r.cover_path from public.rides r where r.id = c.ride_id),
         coalesce(l.media_path is not null and l.deleted_at is null, false)
    from mine c
    left join other o on o.conversation_id = c.id
    left join last l on l.conversation_id = c.id
   order by coalesce(c.last_message_at, c.created_at) desc
   limit 200;
$$;

grant execute on function
  public.send_message(uuid, text, uuid, text),
  public.delete_message(uuid),
  public.conversation_messages(uuid, timestamptz, integer),
  public.my_conversations()
to authenticated;

-- -----------------------------------------------------------------------------
-- Notifications
-- -----------------------------------------------------------------------------
alter table public.notifications drop constraint notifications_kind_check;
alter table public.notifications add constraint notifications_kind_check check (kind in (
  'ride_join_request', 'ride_joined', 'ride_request_approved',
  'ride_request_rejected', 'ride_removed', 'ride_invitation',
  'ride_locked', 'ride_started', 'ride_finished', 'ride_cancelled', 'ride_expired',
  'club_join_request', 'club_request_approved', 'club_request_rejected',
  'club_invitation', 'post_comment', 'post_reaction',
  'club_verification_approved', 'club_verification_rejected',
  'club_verification_expiring', 'club_verification_expired',
  'rider_verification_approved', 'rider_verification_rejected',
  'rider_verification_expiring', 'rider_verification_expired',
  'event_coorganizer_invitation', 'event_coorganizer_accepted',
  'event_coorganizer_declined', 'event_cancelled',
  'club_deletion_requested', 'club_deletion_approved', 'club_deletion_rejected',
  'club_deletion_auto', 'shop_suspended', 'shop_restored', 'maintenance_reminder',
  'solo_contact_request', 'solo_contact_accepted', 'solo_trip_started', 'solo_trip_arrived',
  'solo_trip_cancelled', 'solo_trip_overdue', 'solo_trip_no_news', 'solo_check_in',
  'solo_news_request', 'solo_position_request', 'solo_position_shared', 'solo_ok',
  'badge_awarded', 'challenge_started', 'account_suspended', 'account_restored'));
