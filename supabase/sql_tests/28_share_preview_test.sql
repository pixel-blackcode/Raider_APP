-- =============================================================================
-- Aperçus des liens partagés (D-84) : seul le contenu public est décrit.
-- =============================================================================
begin;

select tests.create_user(u) from unnest(array['ana', 'ben']) u;
select tests.verify_rider('ana');

select tests.authenticate_as('ana');
select public.create_club('Kin Riders', 'Kinshasa', 'public', 'open');
select public.create_club('Secret MC', 'Kinshasa', 'private', 'invite_only', p_is_listed => false);
select public.media_begin_upload('club-media', tests.club_id('Kin Riders') || '/cover-1.jpg', 1000, 'image/jpeg');
update public.clubs set cover_path = tests.club_id('Kin Riders') || '/cover-1.jpg'
 where id = tests.club_id('Kin Riders');

select public.create_ride('Sortie Zongo', now() + interval '2 days', 'Kinshasa', 'Rond-point Victoire',
  'Chutes de Zongo', 'public', 'open', p_publish => true);
select public.create_ride('Brouillon', now() + interval '2 days', 'Kinshasa', 'Gombe', 'Kinkole', 'public', 'open');
select public.create_ride('Entre membres', now() + interval '2 days', 'Kinshasa', 'Gombe', 'Kinkole', 'club', 'open',
  p_club_id => tests.club_id('Kin Riders'), p_publish => true);

select public.media_begin_upload('post-media', tests.uid('ana') || '/p1.jpg', 1000, 'image/jpeg');
select public.create_post(gen_random_uuid(), 'Belle sortie au fleuve',
  p_media_paths => array[tests.uid('ana') || '/p1.jpg']);
select public.create_post(gen_random_uuid(), 'Réunion samedi', 'club', tests.club_id('Kin Riders'));

-- Identifiants notés avant de passer en visiteur (qui ne lit pas les tables).
reset role;
create temp table share_ids as
  select title as k, id from public.rides
  union all select left(body, 5), id from public.posts;
grant select on share_ids to anon;

-- Visiteur sans compte (le Worker utilise la clé publique).
select tests.authenticate_as_anon();

select tests.ok(public.share_preview('club', tests.club_id('Kin Riders')) ->> 'title' = 'Kin Riders',
  'club public : nom visible');
select tests.ok(public.share_preview('club', tests.club_id('Kin Riders')) ->> 'image_path'
  = tests.club_id('Kin Riders') || '/cover-1.jpg', 'club public : photo de couverture R2');
select tests.ok((public.share_preview('club', tests.club_id('Secret MC')) ->> 'private')::boolean
  and public.share_preview('club', tests.club_id('Secret MC')) ->> 'title' is null,
  'club privé non répertorié : aucun détail');

select tests.ok(public.share_preview('ride', (select id from share_ids where k = 'Sortie Zongo'))
  ->> 'destination_label' = 'Chutes de Zongo', 'balade publique : décrite');
select tests.ok(not (public.share_preview('ride', (select id from share_ids where k = 'Sortie Zongo'))
  ? 'start_lat'), 'balade publique : jamais de coordonnées GPS');
select tests.ok((public.share_preview('ride', (select id from share_ids where k = 'Brouillon'))
  ->> 'private')::boolean, 'brouillon : caché');
select tests.ok((public.share_preview('ride', (select id from share_ids where k = 'Entre membres'))
  ->> 'private')::boolean, 'balade réservée aux membres : cachée');

select tests.ok(public.share_preview('post', (select id from share_ids where k = 'Belle'))
  ->> 'image_path' = tests.uid('ana') || '/p1.jpg', 'publication publique : photo');
select tests.ok(not (public.share_preview('post', (select id from share_ids where k = 'Belle'))
  ? 'author_id'), 'publication : pas d''identifiant d''auteur');
select tests.ok((public.share_preview('post', (select id from share_ids where k = 'Réuni'))
  ->> 'private')::boolean, 'publication réservée au club : cachée');

select tests.ok((public.share_preview('club', gen_random_uuid()) ->> 'private')::boolean,
  'identifiant inconnu : même réponse qu''un contenu privé');
select tests.ok(public.share_preview('profil', gen_random_uuid()) is null, 'type inconnu refusé');

-- Club suspendu : plus d'aperçu.
reset role;
update public.clubs set suspended_at = now() where id = tests.club_id('Kin Riders');
select tests.authenticate_as_anon();
select tests.ok((public.share_preview('club', tests.club_id('Kin Riders')) ->> 'private')::boolean,
  'club suspendu : caché');

rollback;
