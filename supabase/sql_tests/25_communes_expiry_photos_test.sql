-- =============================================================================
-- Communes → ville, balades expirées, photos dans les conversations.
-- =============================================================================
begin;

select tests.create_user(u) from unnest(array['chef', 'jean', 'curieux']) u;

-- Communes.
select tests.authenticate_as('jean');
update public.profiles set city = 'Limete' where id = auth.uid();
select tests.ok((select city = 'Kinshasa' from public.profiles where id = auth.uid()), 'Limete → Kinshasa');
update public.profiles set city = 'mont ngafula' where id = auth.uid();
select tests.ok((select city = 'Kinshasa' from public.profiles where id = auth.uid()), 'mont ngafula → Kinshasa');
update public.profiles set city = 'Kampemba' where id = auth.uid();
select tests.ok((select city = 'Lubumbashi' from public.profiles where id = auth.uid()), 'Kampemba → Lubumbashi');

-- Balades : non démarrée → expirée le lendemain ; démarrée → reste en cours.
select tests.authenticate_as('chef');
select public.create_ride('Pas partie', now() + interval '1 day', 'Kinshasa', 'A1', 'B1', 'public', 'open', p_publish => true);
select public.create_ride('Partie', now() + interval '1 day', 'Kinshasa', 'A1', 'B1', 'public', 'open', p_publish => true);
select public.set_ride_status(tests.ride_id('Partie'), 'start');
reset role;
update public.rides set starts_at = now() - interval '2 days' where title in ('Pas partie', 'Partie');
select tests.ok(private.expire_rides() = 1, 'une seule balade expirée');
select tests.ok(tests.ride_state('Pas partie') = 'expired', 'non démarrée : expirée');
select tests.ok(tests.ride_state('Partie') = 'in_progress', 'démarrée : reste en cours (plusieurs jours possibles)');
select tests.ok(private.expire_rides() = 0, 'pas deux fois');
select tests.authenticate_as('chef');
select tests.ok(exists (select 1 from public.notifications where kind = 'ride_expired'), 'organisateur prévenu');
select tests.throws(format($$select public.set_ride_status(%L, 'start')$$, tests.ride_id('Pas partie')),
  'invalid_transition', 'une balade expirée ne démarre plus');
select tests.authenticate_as('jean');
select tests.throws(format($$select public.join_ride(%L)$$, tests.ride_id('Pas partie')),
  'ride_not_joinable', 'ni rejoindre');

-- Photos dans une conversation privée.
select set_config('test.conv', public.open_direct_conversation(tests.uid('chef'))::text, true);
insert into storage.objects (bucket_id, name, owner_id)
values ('message-media', current_setting('test.conv') || '/photo.jpg', auth.uid()::text);
select public.send_message(current_setting('test.conv')::uuid, '', gen_random_uuid(),
  current_setting('test.conv') || '/photo.jpg');
select tests.throws(format($$select public.send_message(%L, '', gen_random_uuid())$$, current_setting('test.conv')),
  'invalid_input', 'message vide sans photo refusé');
select tests.throws(format($$select public.send_message(%L, 'x', gen_random_uuid(), 'autre/photo.jpg')$$,
         current_setting('test.conv')), 'invalid_input', 'photo hors de la conversation refusée');
select tests.authenticate_as('chef');
select tests.ok((select media_path like '%/photo.jpg' from public.conversation_messages(current_setting('test.conv')::uuid)),
  'le destinataire reçoit la photo');
select tests.ok((select last_is_photo from public.my_conversations() where id = current_setting('test.conv')::uuid),
  'aperçu « Photo » dans la boîte de réception');
select tests.ok(tests.count_of(format($$select 1 from storage.objects where bucket_id = 'message-media'
  and private.can_access_conversation(private.try_uuid((storage.foldername(name))[1]))$$)) = 1,
  'le membre peut lire la photo');
select tests.authenticate_as('curieux');
select tests.ok(not private.can_access_conversation(current_setting('test.conv')::uuid),
  'un autre motard ne peut pas lire la photo');

rollback;
