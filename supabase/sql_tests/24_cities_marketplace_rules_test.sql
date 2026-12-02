-- =============================================================================
-- Villes de la RDC (forme officielle) et règles de vente des non-vérifiés.
-- =============================================================================
begin;

select tests.create_user(u) from unnest(array['jean', 'paul', 'marc', 'luc', 'neuf', 'vendeur']) u;
select tests.verify_rider('vendeur');
update public.profiles set created_at = now() where id = tests.uid('neuf');

-- Villes : « Kin », « kinshasa », « LUSHI » → forme officielle.
select tests.authenticate_as('jean');
update public.profiles set city = ' kin ' where id = auth.uid();
select tests.ok((select city = 'Kinshasa' from public.profiles where id = auth.uid()), '« kin » → Kinshasa');
select public.create_ride('Sortie test', now() + interval '1 day', 'mbuji mayi', 'A1', 'B1', 'public', 'open', p_publish => true);
select tests.ok((select city = 'Mbuji-Mayi' from public.rides where title = 'Sortie test'), 'balade : « mbuji mayi » → Mbuji-Mayi');
update public.profiles set city = 'Village Lukolela' where id = auth.uid();
select tests.ok((select city = 'Village Lukolela' from public.profiles where id = auth.uid()),
  'une ville hors liste reste acceptée');
select tests.ok((select count(*) >= 36 from public.cities), 'liste des villes lisible');

-- Non vérifié : pas de moto.
select tests.throws($$select public.create_listing(gen_random_uuid(), 'motorcycle', 'Honda CG 125', 'good', 'Kinshasa')$$,
  'verification_required', 'vente de moto réservée aux vérifiés');
select public.create_listing(gen_random_uuid(), 'helmet', 'Casque LS2', 'good', 'kinshasa');
select tests.ok((select city = 'Kinshasa' from public.listings where title = 'Casque LS2'), 'annonce : ville normalisée');
select tests.throws(format($$select public.update_listing(%L, 'motorcycle', 'Casque LS2', 'good', 'Kinshasa')$$,
         (select id from public.listings where title = 'Casque LS2')),
  'verification_required', 'pas de changement de catégorie vers « moto »');

-- Non vérifié : 5 nouvelles annonces par semaine.
select public.create_listing(gen_random_uuid(), 'parts', 'Pièce ' || i, 'good', 'Kinshasa') from generate_series(1, 4) i;
select tests.throws($$select public.create_listing(gen_random_uuid(), 'parts', 'Pièce 6', 'good', 'Kinshasa')$$,
  'weekly_listing_limit', '6e annonce de la semaine refusée');

-- Compte de moins de 7 jours.
select tests.authenticate_as('neuf');
select tests.throws($$select public.create_listing(gen_random_uuid(), 'helmet', 'Casque neuf', 'new', 'Kinshasa')$$,
  'account_too_new', 'compte trop récent pour vendre');

-- Vérifié : moto permise, pas de limite hebdomadaire.
select tests.authenticate_as('vendeur');
select public.create_listing(gen_random_uuid(), 'motorcycle', 'Yamaha MT-07', 'good', 'Lushi');
select public.create_listing(gen_random_uuid(), 'parts', 'Lot ' || i, 'good', 'Lubumbashi') from generate_series(1, 6) i;
select tests.ok((select count(*) = 7 and bool_and(city = 'Lubumbashi') from public.listings
                  where seller_id = auth.uid()), 'vendeur vérifié : moto et plus de 5 annonces');

-- 3 signalements de motards différents : annonce masquée.
select set_config('test.listing', (select id::text from public.listings where title = 'Yamaha MT-07'), true);
select tests.authenticate_as('paul');
select public.report_content('listing', current_setting('test.listing')::uuid, 'scam');
select tests.authenticate_as('marc');
select public.report_content('listing', current_setting('test.listing')::uuid, 'scam');
reset role;
select tests.ok((select moderation = 'visible' from public.listings where title = 'Yamaha MT-07'), '2 signalements : encore visible');
select tests.authenticate_as('luc');
select public.report_content('listing', current_setting('test.listing')::uuid, 'scam');
reset role;
select tests.ok((select moderation = 'hidden' from public.listings where title = 'Yamaha MT-07'),
  '3 signalements : annonce masquée en attendant l''équipe');

rollback;
