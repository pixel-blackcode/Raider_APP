-- =============================================================================
-- Rider Group — Migration 0033 : aperçus des liens partagés
-- -----------------------------------------------------------------------------
-- D-84 : un club, une balade ou une publication peut être partagé sur
--   WhatsApp, Facebook… par un lien https://go.ridergroup.app/<c|b|p>/<id>.
--   Le Worker « rider-share » (sans session) appelle public.share_preview pour
--   construire la vignette (titre, texte, photo).
--   * Seul le contenu PUBLIC est décrit : club public ou répertorié et non
--     suspendu, balade publique (ou de club ouverte aux non-membres) publiée,
--     publication publique visible dont l'auteur n'est pas suspendu.
--   * Un contenu privé ou introuvable renvoie seulement {kind, private: true} :
--     ni nom, ni ville, ni photo.
--   * Jamais de coordonnées GPS, de participants ni d'identifiants d'auteur.
--   * La photo n'est indiquée que si elle est dans R2 (media_objects).
-- =============================================================================

create or replace function public.share_preview(p_kind text, p_id uuid)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  hidden jsonb := jsonb_build_object('kind', p_kind, 'private', true);
  c public.clubs;
  r public.rides;
  p public.posts;
  img text;
  author text;
begin
  if p_kind not in ('club', 'ride', 'post') or p_id is null then
    return null;
  end if;

  if p_kind = 'club' then
    select * into c from public.clubs where id = p_id;
    if not found or c.suspended_at is not null
       or not (c.visibility = 'public' or c.is_listed) then
      return hidden;
    end if;
    img := coalesce(
      (select o.name from public.media_objects o
        where o.bucket = 'club-media' and o.name = c.cover_path),
      (select o.name from public.media_objects o
        where o.bucket = 'club-media' and o.name = c.logo_path));
    return jsonb_build_object(
      'kind', 'club',
      'title', c.name,
      'city', c.city,
      'description', left(coalesce(c.description, ''), 300),
      'member_count', c.member_count,
      'verified', c.verified_at is not null
                  and (c.verified_until is null or c.verified_until > now()),
      'private_club', c.visibility = 'private',
      'image_bucket', case when img is null then null else 'club-media' end,
      'image_path', img);
  end if;

  if p_kind = 'ride' then
    select * into r from public.rides where id = p_id;
    if not found or r.status = 'draft'
       or not (r.visibility = 'public'
               or (r.visibility = 'club' and r.open_to_non_members))
       or exists (select 1 from public.clubs k
                   where k.id = r.club_id and k.suspended_at is not null) then
      return hidden;
    end if;
    select o.name into img from public.media_objects o
     where o.bucket = 'ride-media' and o.name = r.cover_path;
    return jsonb_build_object(
      'kind', 'ride',
      'title', r.title,
      'city', r.city,
      'description', left(coalesce(r.description, ''), 300),
      'starts_at', r.starts_at,
      'timezone', r.timezone,
      'start_label', r.start_label,
      'destination_label', r.destination_label,
      'distance_km', r.distance_km,
      'difficulty', r.difficulty,
      'status', r.status,
      'participant_count', r.participant_count,
      'max_participants', r.max_participants,
      'club_name', (select k.name from public.clubs k where k.id = r.club_id),
      'image_bucket', case when img is null then null else 'ride-media' end,
      'image_path', img);
  end if;

  select * into p from public.posts where id = p_id;
  if not found or p.audience <> 'public' or p.moderation <> 'visible'
     or private.is_suspended(p.author_id)
     or exists (select 1 from public.clubs k
                 where k.id = p.club_id and k.suspended_at is not null) then
    return hidden;
  end if;
  select coalesce(nullif(pr.display_name, ''), pr.username) into author
    from public.profiles pr where pr.id = p.author_id;
  select o.name into img
    from public.post_media m
    join public.media_objects o on o.bucket = 'post-media' and o.name = m.path
   where m.post_id = p.id
   order by m.position
   limit 1;
  return jsonb_build_object(
    'kind', 'post',
    'title', coalesce(author, 'Un motard'),
    'description', left(coalesce(p.body, ''), 300),
    'created_at', p.created_at,
    'club_name', (select k.name from public.clubs k where k.id = p.club_id),
    'image_bucket', case when img is null then null else 'post-media' end,
    'image_path', img);
end;
$$;

comment on function public.share_preview(text, uuid) is
  'Aperçu public d''un lien partagé (D-84). Contenu public uniquement.';

revoke all on function public.share_preview(text, uuid) from public;
grant execute on function public.share_preview(text, uuid) to anon, authenticated;
