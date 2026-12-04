-- =============================================================================
-- Photos sur Cloudflare R2 : registre media_objects et contrôles du Worker.
-- =============================================================================
begin;

select tests.create_user(u) from unnest(array['ana', 'ben', 'cleo']) u;

-- Envoi dans son dossier : accepté et inscrit.
select tests.authenticate_as('ana');
select public.media_begin_upload('avatars', tests.uid('ana') || '/a-1.jpg', 120000, 'image/jpeg');
select tests.ok(public.media_read_source('avatars', tests.uid('ana') || '/a-1.jpg') = 'r2',
  'le fichier inscrit est servi par R2');

select tests.throws(format($$select public.media_begin_upload('avatars', %L, 1000, 'image/jpeg')$$,
  tests.uid('ben') || '/a.jpg'), 'not_allowed', 'pas d''envoi dans le dossier d''un autre');
select tests.throws(format($$select public.media_begin_upload('avatars', %L, 1000, 'image/gif')$$,
  tests.uid('ana') || '/a.gif'), 'unsupported_image', 'type refusé');
select tests.throws(format($$select public.media_begin_upload('avatars', %L, 3000000, 'image/jpeg')$$,
  tests.uid('ana') || '/b.jpg'), 'image_too_large', 'limite du bucket respectée (2 Mo)');
select tests.throws(format($$select public.media_begin_upload('avatars', %L, 1000, 'image/jpeg')$$,
  tests.uid('ana') || '/a-1.jpg'), 'not_allowed', 'pas d''écrasement d''un fichier existant');
select tests.throws(format($$select public.media_begin_upload('avatars', %L, 1000, 'image/jpeg')$$,
  tests.uid('ana') || '/../x.jpg'), 'not_allowed', 'chemin avec .. refusé');
select tests.throws($$select public.media_begin_upload('verification-docs', 'riders/x/a.jpg', 1000, 'image/jpeg')$$,
  'not_allowed', 'les pièces de vérification restent dans Supabase');
select tests.ok(public.media_read_source('verification-docs', 'riders/x/a.jpg') is null,
  'verification-docs n''est jamais servi par le Worker');
select tests.ok(public.media_read_source('avatars', tests.uid('ana') || '/ancien.jpg') = 'supabase',
  'un ancien fichier est relayé depuis Supabase Storage');

-- Publication : la photo envoyée dans R2 est reconnue.
select public.media_begin_upload('post-media', tests.uid('ana') || '/p1.jpg', 200000, 'image/webp');
select public.create_post(gen_random_uuid(), 'Sortie au fleuve',
  p_media_paths => array[tests.uid('ana') || '/p1.jpg']);
select tests.ok(tests.count_of('select 1 from public.post_media') = 1,
  'photo R2 rattachée à la publication');

-- Lecture par un autre motard selon les règles de la publication.
select tests.authenticate_as('ben');
select tests.ok(public.media_read_source('post-media', tests.uid('ana') || '/p1.jpg') = 'r2',
  'publication publique : photo lisible');
select public.media_begin_upload('post-media', tests.uid('ben') || '/brouillon.jpg', 1000, 'image/png');
select tests.authenticate_as('ana');
select tests.ok(public.media_read_source('post-media', tests.uid('ben') || '/brouillon.jpg') is null,
  'photo non publiée d''un autre : refusée');

-- Messages : seulement les membres de la conversation.
select tests.authenticate_as('cleo');
select tests.throws(format($$select public.media_begin_upload('message-media', %L, 1000, 'image/jpeg')$$,
  gen_random_uuid() || '/m.jpg'), 'not_allowed', 'pas de photo dans une conversation étrangère');

-- Suppression : seulement ses fichiers.
select tests.authenticate_as('ben');
select tests.ok(tests.count_of(format($$select public.media_delete('avatars', array[%L])$$,
  tests.uid('ana') || '/a-1.jpg')) = 0, 'on ne supprime pas le fichier d''un autre');
select tests.authenticate_as('ana');
select tests.ok(tests.count_of(format($$select public.media_list_folder('avatars', %L)$$,
  tests.uid('ana'))) = 1, 'contenu de son dossier listé');
select tests.ok(tests.count_of(format($$select public.media_delete('avatars', array[%L])$$,
  tests.uid('ana') || '/a-1.jpg')) = 1, 'suppression de son fichier');
select tests.ok(public.media_read_source('avatars', tests.uid('ana') || '/a-1.jpg') = 'supabase',
  'le fichier supprimé n''est plus servi par R2');

-- Annulation d'un envoi échoué.
select public.media_begin_upload('garage-media', tests.uid('ana') || '/moto.jpg', 1000, 'image/jpeg');
select public.media_abort_upload('garage-media', tests.uid('ana') || '/moto.jpg');
select tests.ok(not private.media_exists('garage-media', tests.uid('ana') || '/moto.jpg'),
  'envoi annulé : fichier retiré du registre');

-- Aucun accès direct au registre.
select tests.throws('select 1 from public.media_objects', 'permission denied',
  'registre illisible directement');

rollback;
