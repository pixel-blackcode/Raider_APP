-- =============================================================================
-- Rider Group — Migration 0031 : photos sur Cloudflare R2
-- -----------------------------------------------------------------------------
-- D-81 : les photos (profils, clubs, publications, annonces, balades,
--   événements, boutiques, garage, messages) sont stockées dans Cloudflare R2
--   (bucket rider-group-media) derrière le Worker « rider-media ».
--   * Le Worker ne détient aucun secret : il transmet le jeton de session de
--     l'utilisateur à ces fonctions, qui appliquent les mêmes règles que les
--     politiques Storage (lecture, ajout, suppression).
--   * public.media_objects remplace storage.objects comme registre des
--     fichiers : chaque envoi y est inscrit avant d'être écrit dans R2.
--   * Les fichiers déjà présents dans Supabase Storage restent lisibles
--     (le Worker les relaie) ; les contrôles d'existence acceptent les deux.
--   * Les pièces de vérification (verification-docs) restent dans Supabase.
-- =============================================================================

create table public.media_objects (
  bucket text not null,
  name text not null,
  owner_id uuid references auth.users (id) on delete set null default auth.uid(),
  size_bytes integer not null check (size_bytes > 0),
  mime_type text not null,
  created_at timestamptz not null default now(),
  primary key (bucket, name)
);
create index media_objects_owner_idx on public.media_objects (owner_id);
alter table public.media_objects enable row level security;
-- Aucun accès direct : uniquement par les fonctions ci-dessous.
revoke all on public.media_objects from anon, authenticated;

-- Buckets servis par R2 (verification-docs exclu).
create or replace function private.is_r2_bucket(p_bucket text)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select p_bucket in ('avatars', 'club-media', 'post-media', 'listing-media',
                      'ride-media', 'event-media', 'shop-media', 'garage-media',
                      'message-media');
$$;

-- Le fichier existe-t-il (R2 ou Supabase Storage) ?
create or replace function private.media_exists(p_bucket text, p_name text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from public.media_objects o
                  where o.bucket = p_bucket and o.name = p_name)
      or exists (select 1 from storage.objects o
                  where o.bucket_id = p_bucket and o.name = p_name);
$$;

-- Mêmes règles que les politiques storage.objects de chaque bucket.
-- p_op : 'read', 'write' ou 'delete'.
create or replace function private.media_allowed(p_op text, p_bucket text, p_name text)
returns boolean
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  uid uuid := auth.uid();
  top text := (storage.foldername(p_name))[1];
  mine boolean := top = uid::text;
begin
  if uid is null or p_name is null or p_name = '' or p_name like '%..%'
     or p_name like '/%' or p_name ~ '[[:cntrl:]\\]' then
    return false;
  end if;
  if p_op = 'read' then
    return coalesce(case p_bucket
      when 'avatars' then private.can_view_avatar(private.try_uuid(top))
      when 'club-media' then private.can_view_club(private.try_uuid(top))
      when 'post-media' then mine or private.can_view_post_media(p_name)
      when 'listing-media' then mine or private.can_view_listing_media(p_name)
      when 'ride-media' then private.can_view_ride(private.try_uuid(top))
      when 'event-media' then true
      when 'shop-media' then true
      when 'garage-media' then private.can_view_garage_file(p_name)
      when 'message-media' then private.can_access_conversation(private.try_uuid(top))
      else false end, false);
  elsif p_op = 'write' then
    return coalesce(case p_bucket
      when 'avatars' then mine
      when 'club-media' then private.has_club_role(private.try_uuid(top), 'admin')
      when 'post-media' then mine
      when 'listing-media' then mine
      when 'ride-media' then private.can_manage_ride(private.try_uuid(top))
      when 'event-media' then private.can_manage_event(private.try_uuid(top))
      when 'shop-media' then mine
      when 'garage-media' then mine
      when 'message-media' then private.can_access_conversation(private.try_uuid(top))
      else false end, false);
  elsif p_op = 'delete' then
    return coalesce(case p_bucket
      when 'club-media' then private.has_club_role(private.try_uuid(top), 'admin')
      when 'ride-media' then private.can_manage_ride(private.try_uuid(top))
      when 'event-media' then private.can_manage_event(private.try_uuid(top))
      when 'message-media' then exists (
        select 1 from public.media_objects o
         where o.bucket = p_bucket and o.name = p_name and o.owner_id = uid)
      else mine end, false);
  end if;
  return false;
end;
$$;

-- Appelée par le Worker avant d'écrire dans R2 : contrôle les droits, le
-- type et la taille (limites du bucket Supabase correspondant), puis
-- inscrit le fichier.
create or replace function public.media_begin_upload(
  p_bucket text, p_name text, p_size integer, p_mime text)
returns void
language plpgsql
volatile
security definer
set search_path = ''
as $$
declare
  b storage.buckets;
begin
  perform private.require_user();
  select * into b from storage.buckets where id = p_bucket;
  if not found or not private.is_r2_bucket(p_bucket) then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  if not private.media_allowed('write', p_bucket, p_name) then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  if p_mime is null or not (p_mime = any (b.allowed_mime_types)) then
    raise exception 'unsupported_image' using errcode = 'P0001';
  end if;
  if p_size is null or p_size <= 0 or p_size > b.file_size_limit then
    raise exception 'image_too_large' using errcode = 'P0001';
  end if;
  if private.media_exists(p_bucket, p_name) then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  insert into public.media_objects (bucket, name, size_bytes, mime_type)
  values (p_bucket, p_name, p_size, p_mime);
end;
$$;

-- Le Worker annule l'inscription si l'écriture dans R2 a échoué.
create or replace function public.media_abort_upload(p_bucket text, p_name text)
returns void
language sql
volatile
security definer
set search_path = ''
as $$
  delete from public.media_objects
   where bucket = p_bucket and name = p_name
     and owner_id = auth.uid()
     and created_at > now() - interval '10 minutes';
$$;

-- Lecture : 'r2' (fichier dans R2), 'supabase' (ancien fichier, relayé
-- depuis Supabase Storage qui applique ses propres règles) ou null (refus).
create or replace function public.media_read_source(p_bucket text, p_name text)
returns text
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not private.is_r2_bucket(p_bucket) then
    return null;
  end if;
  if exists (select 1 from public.media_objects o
              where o.bucket = p_bucket and o.name = p_name) then
    return case when private.media_allowed('read', p_bucket, p_name)
                then 'r2' end;
  end if;
  return 'supabase';
end;
$$;

-- Suppression : retire du registre les fichiers autorisés et renvoie leurs
-- chemins ; le Worker les efface ensuite de R2.
create or replace function public.media_delete(p_bucket text, p_names text[])
returns setof text
language plpgsql
volatile
security definer
set search_path = ''
as $$
begin
  perform private.require_user();
  if not private.is_r2_bucket(p_bucket) or coalesce(cardinality(p_names), 0) > 100 then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  return query
    delete from public.media_objects o
     where o.bucket = p_bucket
       and o.name = any (p_names)
       and private.media_allowed('delete', p_bucket, o.name)
    returning o.name;
end;
$$;

-- Contenu d'un dossier que l'on peut supprimer (suppression de compte).
create or replace function public.media_list_folder(p_bucket text, p_folder text)
returns setof text
language sql
stable
security definer
set search_path = ''
as $$
  select o.name from public.media_objects o
   where o.bucket = p_bucket
     and o.name like replace(replace(p_folder, '%', ''), '_', '\_') || '/%'
     and private.media_allowed('delete', p_bucket, o.name)
   limit 1000;
$$;

revoke all on function private.is_r2_bucket(text) from public;
revoke all on function private.media_exists(text, text) from public;
revoke all on function private.media_allowed(text, text, text) from public;
revoke all on function public.media_begin_upload(text, text, integer, text) from public, anon;
revoke all on function public.media_abort_upload(text, text) from public, anon;
revoke all on function public.media_read_source(text, text) from public, anon;
revoke all on function public.media_delete(text, text[]) from public, anon;
revoke all on function public.media_list_folder(text, text) from public, anon;
grant execute on function private.media_exists(text, text) to authenticated;
grant execute on function public.media_begin_upload(text, text, integer, text) to authenticated;
grant execute on function public.media_abort_upload(text, text) to authenticated;
grant execute on function public.media_read_source(text, text) to authenticated;
grant execute on function public.media_delete(text, text[]) to authenticated;
grant execute on function public.media_list_folder(text, text) to authenticated;
