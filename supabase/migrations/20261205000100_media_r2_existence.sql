-- =============================================================================
-- Rider Group — Migration 0032 : contrôles d'existence des photos (R2 ou
-- Supabase Storage), suite de la migration 0031 (D-81).
-- (Fonctions reprises à l'identique, seul le contrôle d'existence change.)
-- -----------------------------------------------------------------------------

create or replace function public.create_post(
  p_client_ref uuid,
  p_body text default '',
  p_audience public.post_audience default 'public',
  p_club_id uuid default null,
  p_media_paths text[] default '{}'
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := private.require_user();
  existing uuid;
  created uuid;
  v_body text := btrim(coalesce(p_body, ''));
  v_paths text[] := coalesce(p_media_paths, '{}');
  i integer;
begin
  if p_client_ref is null then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  select id into existing from public.posts where author_id = uid and client_ref = p_client_ref;
  if found then
    return existing;
  end if;

  if (v_body = '' and cardinality(v_paths) = 0) or char_length(v_body) > 2000
     or cardinality(v_paths) > 10
     or (p_audience = 'club' and p_club_id is null) then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  if p_club_id is not null and not (
       private.is_club_member(p_club_id)
       and exists (select 1 from public.clubs where id = p_club_id and suspended_at is null)) then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  if (select count(*) from public.posts
       where author_id = uid and created_at > now() - interval '1 hour') >= 10 then
    raise exception 'rate_limited' using errcode = 'P0001';
  end if;
  for i in 1 .. cardinality(v_paths) loop
    if v_paths[i] is null
       or v_paths[i] not like uid::text || '/%'
       or not private.media_exists('post-media', v_paths[i])
       or exists (select 1 from public.post_media m where m.path = v_paths[i]) then
      raise exception 'invalid_input' using errcode = 'P0001';
    end if;
  end loop;

  insert into public.posts (author_id, club_id, audience, body, client_ref)
  values (uid, p_club_id, p_audience, v_body, p_client_ref)
  returning id into created;
  for i in 1 .. cardinality(v_paths) loop
    insert into public.post_media (post_id, position, path) values (created, i - 1, v_paths[i]);
  end loop;
  return created;
end;
$$;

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
       or not private.media_exists('message-media', p_media_path)) then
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

create or replace function private.check_listing_media(p_uid uuid, p_paths text[], p_listing_id uuid)
returns void
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  i integer;
begin
  if cardinality(p_paths) > 10 then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  for i in 1 .. cardinality(p_paths) loop
    if p_paths[i] is null
       or p_paths[i] not like p_uid::text || '/%'
       or not private.media_exists('listing-media', p_paths[i])
       or exists (select 1 from public.listing_media m
                   where m.path = p_paths[i] and m.listing_id is distinct from p_listing_id) then
      raise exception 'invalid_input' using errcode = 'P0001';
    end if;
  end loop;
end;
$$;

create or replace function public.set_ride_cover(p_ride_id uuid, p_path text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  old text;
begin
  perform private.require_user();
  if not private.can_manage_ride(p_ride_id) then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  if p_path is not null and (
       p_path not like p_ride_id::text || '/%'
       or not private.media_exists('ride-media', p_path)) then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  select cover_path into old from public.rides where id = p_ride_id;
  update public.rides set cover_path = p_path, updated_at = now() where id = p_ride_id;
  return old;
end;
$$;

create or replace function public.set_event_cover(p_event_id uuid, p_path text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  old text;
begin
  perform private.require_user();
  if not private.can_manage_event(p_event_id) then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  if p_path is not null and (
       p_path not like p_event_id::text || '/%'
       or not private.media_exists('event-media', p_path)) then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  select cover_path into old from public.events where id = p_event_id;
  update public.events set cover_path = p_path, updated_at = now() where id = p_event_id;
  return old;
end;
$$;

create or replace function public.set_my_shop_logo(p_path text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := private.require_user();
  old text;
begin
  if p_path is not null and (
       p_path not like uid::text || '/%'
       or not private.media_exists('shop-media', p_path)) then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  select logo_path into old from public.shops where owner_id = uid;
  if not found then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  update public.shops set logo_path = p_path, updated_at = now() where owner_id = uid;
  return old;
end;
$$;

create or replace function public.set_motorcycle_photo(p_id uuid, p_path text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := private.require_user();
  old text;
begin
  select photo_path into old from public.motorcycles where id = p_id and owner_id = uid;
  if not found then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  if p_path is not null and (
       p_path not like uid::text || '/%'
       or not private.media_exists('garage-media', p_path)) then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  update public.motorcycles set photo_path = p_path, updated_at = now() where id = p_id;
  return old;
end;
$$;

create or replace function public.add_maintenance(
  p_moto_id uuid,
  p_kind text,
  p_done_on date,
  p_odometer_km integer default null,
  p_cost numeric default null,
  p_currency text default 'USD',
  p_garage text default null,
  p_note text default null,
  p_invoice_path text default null,
  p_remind_next boolean default false
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := private.require_user();
  created uuid;
  next_km integer;
  next_months smallint;
begin
  if not private.owns_moto(p_moto_id) then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  if p_kind not in ('oil', 'tires', 'brakes', 'chain', 'service', 'battery', 'other')
     or p_done_on is null or p_done_on > current_date + 1
     or (p_odometer_km is not null and p_odometer_km not between 0 and 2000000)
     or (p_cost is not null and p_cost not between 0 and 1000000000)
     or coalesce(p_currency, 'USD') not in ('USD', 'CDF')
     or char_length(coalesce(p_garage, '')) > 80
     or char_length(coalesce(p_note, '')) > 500
     or (p_invoice_path is not null and (p_invoice_path not like uid::text || '/%'
         or not private.media_exists('garage-media', p_invoice_path))) then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;
  insert into public.maintenance_records (moto_id, kind, done_on, odometer_km, cost, currency,
                                          garage, note, invoice_path)
  values (p_moto_id, p_kind, p_done_on, p_odometer_km, p_cost, coalesce(p_currency, 'USD'),
          nullif(btrim(p_garage), ''), nullif(btrim(p_note), ''), p_invoice_path)
  returning id into created;

  -- Le compteur de la moto avance avec l'entretien saisi.
  if p_odometer_km is not null then
    update public.motorcycles set odometer_km = greatest(odometer_km, p_odometer_km), updated_at = now()
     where id = p_moto_id;
  end if;
  -- Un rappel du même type est considéré comme fait.
  update public.maintenance_reminders set done_at = now()
   where moto_id = p_moto_id and kind = p_kind and done_at is null;
  -- Rappel suivant (valeurs usuelles par type).
  if p_remind_next then
    next_km := case p_kind when 'oil' then 3000 when 'chain' then 1000 when 'tires' then 10000
                           when 'brakes' then 10000 when 'service' then 6000 else null end;
    next_months := case p_kind when 'oil' then 6 when 'service' then 12 when 'battery' then 24
                               when 'brakes' then 12 else null end;
    if next_km is not null or next_months is not null then
      insert into public.maintenance_reminders (moto_id, kind, due_date, due_km, interval_km,
                                                interval_months)
      values (p_moto_id, p_kind,
              case when next_months is not null then p_done_on + make_interval(months => next_months) end,
              case when next_km is not null then coalesce(p_odometer_km,
                     (select odometer_km from public.motorcycles where id = p_moto_id)) + next_km end,
              next_km, next_months);
    end if;
  end if;
  return created;
end;
$$;
