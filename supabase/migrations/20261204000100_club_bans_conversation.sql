-- =============================================================================
-- Clubs : retrait réservé aux administrateurs, bannissement, conversation de
-- club (tous les membres, automatiquement).
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. Retrait d'un membre : propriétaire ou administrateur seulement (les
--    modérateurs gèrent le contenu, pas les membres), et rang supérieur.
-- -----------------------------------------------------------------------------
create or replace function public.remove_club_member(p_club_id uuid, p_user_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := private.require_user();
  actor_rank integer := private.club_role_rank(private.club_role_of(p_club_id, uid));
  target_role public.club_role := private.club_role_of(p_club_id, p_user_id);
begin
  if target_role is null then
    raise exception 'not_member' using errcode = 'P0001';
  end if;
  if p_user_id = uid
     or actor_rank < private.club_role_rank('admin')
     or actor_rank <= private.club_role_rank(target_role) then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;

  delete from public.club_members where club_id = p_club_id and user_id = p_user_id;
  perform private.log_action('club.member.remove', 'club', p_club_id,
    jsonb_build_object('user_id', p_user_id, 'role', target_role));
end;
$$;

-- -----------------------------------------------------------------------------
-- 2. Bannissement
-- -----------------------------------------------------------------------------
create table public.club_bans (
  club_id     uuid not null references public.clubs (id) on delete cascade,
  user_id     uuid not null references public.profiles (id) on delete cascade,
  banned_by   uuid references public.profiles (id) on delete set null,
  reason      text check (reason is null or char_length(reason) <= 500),
  created_at  timestamptz not null default now(),
  primary key (club_id, user_id)
);
create index club_bans_user_idx on public.club_bans (user_id);
create index club_bans_banned_by_idx on public.club_bans (banned_by);

alter table public.club_bans enable row level security;
revoke all on public.club_bans from anon, authenticated;
grant select on public.club_bans to authenticated;
-- Seuls les responsables voient la liste ; le motard banni ne la voit pas.
create policy "club_bans: responsables du club"
  on public.club_bans for select to authenticated
  using (private.has_club_role(club_id, 'admin'));

create or replace function private.is_banned_from_club(p_club_id uuid, p_user_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from public.club_bans b
                  where b.club_id = p_club_id and b.user_id = p_user_id);
$$;

-- Garde-fous au plus près des données : adhésion directe, acceptation d'une
-- demande ou d'une invitation, nouvelle demande, nouvelle invitation.
create or replace function private.block_banned_membership()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if tg_table_name = 'club_invitations' then
    if private.is_banned_from_club(new.club_id, new.invitee_id) then
      raise exception 'user_banned' using errcode = 'P0001';
    end if;
  elsif private.is_banned_from_club(new.club_id, new.user_id) then
    raise exception 'join_not_allowed' using errcode = 'P0001';
  end if;
  return new;
end;
$$;

create trigger club_members_block_banned
  before insert on public.club_members
  for each row execute function private.block_banned_membership();
create trigger club_join_requests_block_banned
  before insert on public.club_join_requests
  for each row execute function private.block_banned_membership();
create trigger club_invitations_block_banned
  before insert on public.club_invitations
  for each row execute function private.block_banned_membership();

create or replace function public.ban_club_member(
  p_club_id uuid, p_user_id uuid, p_reason text default null
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := private.require_user();
  actor_rank integer := private.club_role_rank(private.club_role_of(p_club_id, uid));
  target_role public.club_role := private.club_role_of(p_club_id, p_user_id);
  v_reason text := nullif(btrim(coalesce(p_reason, '')), '');
begin
  if p_user_id = uid
     or actor_rank < private.club_role_rank('admin')
     or (target_role is not null and actor_rank <= private.club_role_rank(target_role)) then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  if not exists (select 1 from public.profiles where id = p_user_id) then
    raise exception 'user_not_found' using errcode = 'P0001';
  end if;
  if v_reason is not null and char_length(v_reason) > 500 then
    raise exception 'invalid_input' using errcode = 'P0001';
  end if;

  insert into public.club_bans (club_id, user_id, banned_by, reason)
  values (p_club_id, p_user_id, uid, v_reason)
  on conflict (club_id, user_id)
    do update set reason = excluded.reason, banned_by = excluded.banned_by, created_at = now();

  delete from public.club_members where club_id = p_club_id and user_id = p_user_id;
  update public.club_join_requests
     set status = 'rejected', decided_at = now(), decided_by = uid
   where club_id = p_club_id and user_id = p_user_id and status = 'pending';
  update public.club_invitations
     set status = 'revoked', responded_at = now()
   where club_id = p_club_id and invitee_id = p_user_id and status = 'pending';

  perform private.log_action('club.member.ban', 'club', p_club_id,
    jsonb_build_object('user_id', p_user_id, 'role', target_role, 'reason', v_reason));
end;
$$;

create or replace function public.unban_club_member(p_club_id uuid, p_user_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform private.require_user();
  if not private.has_club_role(p_club_id, 'admin') then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  delete from public.club_bans where club_id = p_club_id and user_id = p_user_id;
  if found then
    perform private.log_action('club.member.unban', 'club', p_club_id,
      jsonb_build_object('user_id', p_user_id));
  end if;
end;
$$;

create or replace function public.club_banned_users(p_club_id uuid)
returns table (
  user_id uuid,
  display_name text,
  username text,
  avatar_path text,
  reason text,
  banned_at timestamptz,
  banned_by_name text
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  perform private.require_user();
  if not private.has_club_role(p_club_id, 'admin') then
    raise exception 'not_allowed' using errcode = 'P0001';
  end if;
  return query
    select b.user_id, p.display_name, p.username,
           case when private.can_view_avatar(p.id) then p.avatar_path end,
           b.reason, b.created_at,
           (select a.display_name from public.profiles a where a.id = b.banned_by)
      from public.club_bans b
      join public.profiles p on p.id = b.user_id
     where b.club_id = p_club_id
     order by b.created_at desc;
end;
$$;

-- -----------------------------------------------------------------------------
-- 3. Conversation de club : une par club, accessible à tous les membres.
--    Les membres y sont ajoutés et retirés automatiquement (retrait, départ,
--    bannissement : l'accès disparaît aussitôt).
-- -----------------------------------------------------------------------------
alter table public.conversations
  add column club_id uuid unique references public.clubs (id) on delete cascade;

alter table public.conversations drop constraint conversations_kind_shape;
alter table public.conversations add constraint conversations_kind_shape check (
  (kind = 'ride' and ride_id is not null and direct_key is null and club_id is null)
  or (kind = 'direct' and ride_id is null and direct_key is not null and club_id is null)
  or (kind = 'group' and ride_id is null and direct_key is null and club_id is null
      and title is not null)
  or (kind = 'club' and club_id is not null and ride_id is null and direct_key is null));

create or replace function private.can_access_conversation(p_conversation_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.conversations c
     where c.id = p_conversation_id
       and case c.kind
             when 'ride' then private.is_ride_participant(c.ride_id)
                              or private.can_manage_ride(c.ride_id)
             when 'club' then exists (select 1 from public.club_members cm
                                       where cm.club_id = c.club_id
                                         and cm.user_id = (select auth.uid()))
             else exists (select 1 from public.conversation_members m
                           where m.conversation_id = c.id
                             and m.user_id = (select auth.uid()))
           end
  );
$$;

create or replace function private.club_conversation_on_create()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.conversations (kind, club_id, created_by)
  values ('club', new.id, new.owner_id)
  on conflict (club_id) do nothing;
  return new;
end;
$$;

create trigger clubs_create_conversation
  after insert on public.clubs
  for each row execute function private.club_conversation_on_create();

create or replace function private.club_conversation_sync_member()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if tg_op = 'INSERT' then
    insert into public.conversation_members (conversation_id, user_id, last_read_at)
    select c.id, new.user_id, now()
      from public.conversations c where c.club_id = new.club_id
    on conflict do nothing;
    return new;
  end if;
  delete from public.conversation_members m
   using public.conversations c
   where c.club_id = old.club_id and m.conversation_id = c.id and m.user_id = old.user_id;
  return old;
end;
$$;

create trigger club_members_sync_conversation
  after insert or delete on public.club_members
  for each row execute function private.club_conversation_sync_member();

-- Clubs existants : conversation et membres.
insert into public.conversations (kind, club_id, created_by)
select 'club', c.id, c.owner_id from public.clubs c
on conflict (club_id) do nothing;
insert into public.conversation_members (conversation_id, user_id, last_read_at)
select v.id, m.user_id, now()
  from public.club_members m
  join public.conversations v on v.club_id = m.club_id
on conflict do nothing;

create or replace function public.open_club_conversation(p_club_id uuid)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := private.require_user();
  conv uuid;
begin
  if private.club_role_of(p_club_id, uid) is null then
    raise exception 'not_member' using errcode = 'P0001';
  end if;
  insert into public.conversations (kind, club_id, created_by)
  values ('club', p_club_id, uid)
  on conflict (club_id) do nothing;
  select id into conv from public.conversations where club_id = p_club_id;
  insert into public.conversation_members (conversation_id, user_id, last_read_at)
  values (conv, uid, now()) on conflict do nothing;
  return conv;
end;
$$;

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
  last_is_photo boolean,
  club_id uuid,
  club_logo text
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
           when 'club' then (select k.name from public.clubs k where k.id = c.club_id)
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
         coalesce(l.media_path is not null and l.deleted_at is null, false),
         c.club_id,
         (select k.logo_path from public.clubs k where k.id = c.club_id)
    from mine c
    left join other o on o.conversation_id = c.id
    left join last l on l.conversation_id = c.id
   order by coalesce(c.last_message_at, c.created_at) desc
   limit 200;
$$;

revoke all on function
  private.is_banned_from_club(uuid, uuid),
  private.block_banned_membership(),
  private.club_conversation_on_create(),
  private.club_conversation_sync_member(),
  public.ban_club_member(uuid, uuid, text),
  public.unban_club_member(uuid, uuid),
  public.club_banned_users(uuid),
  public.open_club_conversation(uuid),
  public.my_conversations()
from public, anon;
grant execute on function
  public.ban_club_member(uuid, uuid, text),
  public.unban_club_member(uuid, uuid),
  public.club_banned_users(uuid),
  public.open_club_conversation(uuid),
  public.my_conversations()
to authenticated;
