import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rider_group/app/router/app_router.dart';
import 'package:rider_group/app/router/app_routes.dart';
import 'package:rider_group/features/clubs/domain/club.dart';

import '../../helpers/fakes.dart';
import '../../helpers/signed_in_app.dart';
import 'clubs_flow_test.dart' show verifiedProfiles;

Future<void> go(
  WidgetTester tester,
  ProviderContainer container,
  String path,
) async {
  unawaited(container.read(routerProvider).push(path));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('le propriétaire bannit un membre puis lève le bannissement', (
    tester,
  ) async {
    final clubs = FakeClubsRepository(
      currentUserId: alice.id,
      profiles: testProfiles,
    );
    final kin = clubs.addClub(
      name: 'Kin Riders',
      ownerId: alice.id,
      members: {bob.id: ClubRole.member},
    );
    final container = await pumpOnlineApp(
      tester,
      auth: signedInAs(alice),
      clubs: clubs,
    );
    await go(tester, container, AppRoutes.club(kin.id));

    // Photos du club modifiables directement depuis la fiche.
    expect(find.byKey(const Key('club-change-cover')), findsOneWidget);
    expect(find.byKey(const Key('club-change-logo')), findsOneWidget);

    await tester.ensureVisible(find.byKey(Key('club-member-menu-${bob.id}')));
    await tester.tap(find.byKey(Key('club-member-menu-${bob.id}')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key('club-member-ban-${bob.id}')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Arnaque');
    await tester.tap(find.text('Bannir'));
    await tester.pumpAndSettle();
    expect(clubs.calls, contains('ban:bob:Arnaque'));
    expect(find.byKey(Key('club-member-${bob.id}')), findsNothing);

    await tester.ensureVisible(find.byKey(const Key('club-bans')));
    await tester.tap(find.text('1 motard banni'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Arnaque'), findsOneWidget);
    await tester.tap(find.byKey(Key('club-unban-${bob.id}')));
    await tester.pumpAndSettle();
    expect(clubs.calls, contains('unban:bob'));
  });

  testWidgets('un modérateur ne peut ni retirer ni bannir', (tester) async {
    final clubs = FakeClubsRepository(
      currentUserId: bob.id,
      profiles: testProfiles,
    );
    final kin = clubs.addClub(
      name: 'Kin Riders',
      ownerId: alice.id,
      members: {bob.id: ClubRole.moderator, carol.id: ClubRole.member},
    );
    final container = await pumpOnlineApp(
      tester,
      auth: signedInAs(bob),
      clubs: clubs,
    );
    await go(tester, container, AppRoutes.club(kin.id));
    expect(find.byKey(Key('club-member-menu-${carol.id}')), findsNothing);
    expect(find.byKey(const Key('club-change-cover')), findsNothing);
    expect(find.byKey(const Key('club-bans')), findsNothing);
  });

  testWidgets(
    'discussion du club : ouverte depuis la fiche, mention « Club »',
    (tester) async {
      final clubs = FakeClubsRepository(
        currentUserId: bob.id,
        profiles: testProfiles,
      );
      final kin = clubs.addClub(
        name: 'Kin Riders',
        ownerId: alice.id,
        members: {bob.id: ClubRole.member},
      );
      final messaging = FakeMessagingRepository(
        currentUserId: bob.id,
        profiles: testProfiles,
      );
      final container = await pumpOnlineApp(
        tester,
        auth: signedInAs(bob),
        clubs: clubs,
        messaging: messaging,
      );
      await go(tester, container, AppRoutes.club(kin.id));
      await tester.tap(find.byKey(const Key('club-chat')));
      await tester.pumpAndSettle();
      expect(messaging.calls, contains('openClub:${kin.id}'));
      expect(find.byKey(const Key('chat-field')), findsOneWidget);
      expect(find.text('Club'), findsWidgets);
      await tester.tap(find.byKey(const Key('chat-header')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('club-detail-name')), findsOneWidget);
    },
  );

  testWidgets('créer un regroupement moto : visible et présélectionné', (
    tester,
  ) async {
    final container = await pumpOnlineApp(
      tester,
      auth: signedInAs(alice),
      profiles: verifiedProfiles(),
    );
    await go(tester, container, AppRoutes.clubs);
    expect(find.byKey(const Key('clubs-new-regroupement')), findsOneWidget);
    await tester.tap(find.byKey(const Key('clubs-new-regroupement')));
    await tester.pumpAndSettle();
    expect(find.text('Créer un regroupement moto'), findsWidgets);
    expect(find.text('Créer le regroupement'), findsOneWidget);
  });
}
