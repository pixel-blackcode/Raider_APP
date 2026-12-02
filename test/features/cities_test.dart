import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rider_group/app/router/app_router.dart';
import 'package:rider_group/app/router/app_routes.dart';
import 'package:rider_group/core/geo/drc_cities.dart';
import 'package:rider_group/features/profile/domain/profile.dart';

import '../helpers/fakes.dart';
import '../helpers/signed_in_app.dart';

Future<void> go(
  WidgetTester tester,
  ProviderContainer container,
  String path,
) async {
  unawaited(container.read(routerProvider).push(path));
  await tester.pumpAndSettle();
}

void main() {
  test('villes : forme officielle et suggestions', () {
    expect(normalizeCity(' kin '), 'Kinshasa');
    expect(normalizeCity('mbuji mayi'), 'Mbuji-Mayi');
    expect(normalizeCity('LUSHI'), 'Lubumbashi');
    expect(normalizeCity('Village  Lukolela'), 'Village Lukolela');
    expect(sameCity('kinshasa', 'Kinshasa'), isTrue);
    expect(citySuggestions('lub').first, 'Lubumbashi');
    expect(citySuggestions('kin').first, 'Kinshasa');
  });

  testWidgets('sans ville : écran obligatoire, puis l\'application', (
    tester,
  ) async {
    final profiles = FakeProfileRepository([
      const Profile(id: 'alice', username: 'alice', displayName: 'Alice'),
      bob,
    ]);
    await pumpOnlineApp(tester, auth: signedInAs(alice), profiles: profiles);
    expect(find.byKey(const Key('choose-city')), findsOneWidget);
    expect(find.byKey(const Key('app-nav')), findsNothing);

    await tester.tap(find.byKey(const Key('choose-city-Goma')));
    await tester.pumpAndSettle();
    expect(profiles.profiles['alice']!.city, 'Goma');
    expect(find.byKey(const Key('choose-city')), findsNothing);
    expect(find.byKey(const Key('app-nav')), findsOneWidget);
  });

  testWidgets('balades : ma ville par défaut, puis toute la RDC', (
    tester,
  ) async {
    final rides = FakeRidesRepository(
      currentUserId: alice.id,
      profiles: testProfiles,
    )..addRide(title: 'Kinkole', organizerId: bob.id);
    final container = await pumpOnlineApp(
      tester,
      auth: signedInAs(alice),
      rides: rides,
    );
    await go(tester, container, AppRoutes.rides);
    expect(rides.discoverCities.last, 'Kinshasa');
    expect(find.text('Kinkole'), findsWidgets);

    await tester.tap(find.byKey(const Key('city-filter')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('city-choice-Goma')));
    await tester.pumpAndSettle();
    expect(rides.discoverCities.last, 'Goma');

    await tester.tap(find.byKey(const Key('city-filter')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('city-choice-all')));
    await tester.pumpAndSettle();
    expect(rides.discoverCities.last, isNull);
    expect(find.text('Toute la RDC'), findsOneWidget);
  });

  testWidgets('annonce d\'un vendeur non vérifié : avertissement', (
    tester,
  ) async {
    final market = FakeMarketplaceRepository(
      currentUserId: alice.id,
      profiles: testProfiles,
    );
    final l = market.add(sellerId: bob.id);
    final container = await pumpOnlineApp(
      tester,
      auth: signedInAs(alice),
      marketplace: market,
    );
    await go(tester, container, AppRoutes.listing(l.id));
    expect(find.text('Vendeur · Vendeur non vérifié'), findsOneWidget);
    final warning = find.byKey(const Key('listing-scam-warning'));
    await tester.ensureVisible(warning);
    expect(warning, findsOneWidget);
  });
}
