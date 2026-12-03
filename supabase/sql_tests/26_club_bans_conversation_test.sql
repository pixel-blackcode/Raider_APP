-- =============================================================================
-- Clubs : retrait par les administrateurs seulement, bannissement,
-- conversation de club automatique.
-- =============================================================================
begin;

select tests.create_user(u) from unnest(array['patron', 'adjoint', 'modo', 'membre', 'intrus', 'autre']) u;
select tests.verify_rider('patron');

select tests.authenticate_as('patron');
select public.create_club('Lions MC', 'Kinshasa', 'public', 'open');
select tests.ok(exists (select 1 from public.my_conversations()
                         where kind = 'club' and title = 'Lions MC'),
  'conversation du club créée avec le club, visible du propriétaire');

select tests.authenticate_as('adjoint');
select public.join_club(tests.club_id('Lions MC'));
select tests.authenticate_as('modo');
select public.join_club(tests.club_id('Lions MC'));
select tests.authenticate_as('membre');
select public.join_club(tests.club_id('Lions MC'));
select tests.ok(exists (select 1 from public.my_conversations() where kind = 'club'),
  'un nouveau membre voit la conversation du club dans ses messages');
select set_config('test.conv',
  (select id::text from public.my_conversations() where kind = 'club'), true);
select public.send_message(current_setting('test.conv')::uuid, 'Salut le club', gen_random_uuid());

select tests.authenticate_as('patron');
select public.set_club_member_role(tests.club_id('Lions MC'), tests.uid('adjoint'), 'admin');
select public.set_club_member_role(tests.club_id('Lions MC'), tests.uid('modo'), 'moderator');
select tests.ok((select last_message = 'Salut le club' from public.my_conversations()
                  where kind = 'club'), 'le propriétaire lit les messages du club');

-- Retrait : les modérateurs et les membres ne retirent personne.
select tests.authenticate_as('modo');
select tests.throws(format('select public.remove_club_member(%L, %L)',
  tests.club_id('Lions MC'), tests.uid('membre')), 'not_allowed', 'un modérateur ne retire plus de membre');
select tests.throws(format('select public.ban_club_member(%L, %L)',
  tests.club_id('Lions MC'), tests.uid('membre')), 'not_allowed', 'un modérateur ne bannit pas');
select tests.authenticate_as('membre');
select tests.throws(format('select public.remove_club_member(%L, %L)',
  tests.club_id('Lions MC'), tests.uid('modo')), 'not_allowed', 'un membre simple ne retire personne');
select tests.throws(format('select public.club_banned_users(%L)', tests.club_id('Lions MC')),
  'not_allowed', 'un membre ne voit pas la liste des bannis');

-- Bannissement par un administrateur.
select tests.authenticate_as('adjoint');
select tests.throws(format('select public.ban_club_member(%L, %L)',
  tests.club_id('Lions MC'), tests.uid('patron')), 'not_allowed', 'un administrateur ne bannit pas le propriétaire');
select public.ban_club_member(tests.club_id('Lions MC'), tests.uid('membre'), 'Arnaque');
select tests.ok(private.club_role_of(tests.club_id('Lions MC'), tests.uid('membre')) is null,
  'le banni est retiré du club');
select tests.ok((select count(*) = 1 from public.club_banned_users(tests.club_id('Lions MC'))
                  where reason = 'Arnaque'), 'il apparaît dans la liste des bannis');
select public.ban_club_member(tests.club_id('Lions MC'), tests.uid('intrus'));
select tests.ok((select count(*) = 2 from public.club_banned_users(tests.club_id('Lions MC'))),
  'on peut bannir un motard qui n''est pas membre');

select tests.authenticate_as('membre');
select tests.ok(not exists (select 1 from public.my_conversations() where kind = 'club'),
  'le banni ne voit plus la conversation du club');
select tests.ok(not private.can_access_conversation(current_setting('test.conv')::uuid),
  'ni ses messages');
select tests.throws(format('select public.join_club(%L)', tests.club_id('Lions MC')),
  'join_not_allowed', 'le banni ne peut pas revenir');
select tests.ok(tests.count_of('select 1 from public.club_bans') = 0,
  'le banni ne voit pas qu''il est banni (liste invisible)');

select tests.authenticate_as('patron');
select tests.throws(format('select public.invite_to_club(%L, %L)',
  tests.club_id('Lions MC'), tests.uid('membre')), 'user_banned', 'on ne peut pas inviter un banni');
select public.unban_club_member(tests.club_id('Lions MC'), tests.uid('membre'));
select tests.authenticate_as('membre');
select public.join_club(tests.club_id('Lions MC'));
select tests.ok(private.club_role_of(tests.club_id('Lions MC'), tests.uid('membre')) = 'member',
  'après levée du bannissement, il peut revenir');
select tests.ok(exists (select 1 from public.my_conversations() where kind = 'club'),
  'et retrouve la conversation du club');

-- Retrait simple par un administrateur : conversation retirée aussi.
select tests.authenticate_as('adjoint');
select public.remove_club_member(tests.club_id('Lions MC'), tests.uid('modo'));
select tests.authenticate_as('modo');
select tests.ok(not exists (select 1 from public.my_conversations() where kind = 'club'),
  'un membre retiré perd la conversation du club');
select tests.authenticate_as('autre');
select tests.throws(format('select public.open_club_conversation(%L)', tests.club_id('Lions MC')),
  'not_member', 'un non-membre n''ouvre pas la conversation du club');
select tests.throws(format($$select public.send_message(%L, 'spam', gen_random_uuid())$$,
  current_setting('test.conv')), 'conversation_not_found', 'ni n''y écrit');

rollback;
