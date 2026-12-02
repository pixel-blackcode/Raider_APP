import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rider_group/app/router/app_router.dart';
import 'package:rider_group/app/router/app_routes.dart';
import 'package:rider_group/features/messages/domain/messaging.dart';
import 'package:rider_group/features/rides/domain/ride.dart';

import '../../helpers/fakes.dart';
import '../../helpers/signed_in_app.dart';

Future<void> go(
  WidgetTester tester,
  ProviderContainer container,
  String path,
) async {
  unawaited(container.read(routerProvider).push(path));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('envoyer une photo avec légende dans une conversation', (
    tester,
  ) async {
    final messaging = FakeMessagingRepository(
      currentUserId: alice.id,
      profiles: testProfiles,
    );
    final conv = messaging.addConversation(
      kind: ConversationKind.group,
      title: 'Les motards',
      memberIds: {bob.id},
    );
    final media = FakeMediaRepository();
    final container = await pumpOnlineApp(
      tester,
      auth: signedInAs(alice),
      messaging: messaging,
      media: media,
      picker: FakePhotoPicker(FakePhotoPicker.jpeg()),
    );
    await go(tester, container, AppRoutes.chat(conv.id));
    // En-tête : mention « Groupe ».
    expect(find.text('Groupe'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('chat-field')), 'Au départ');
    await tester.tap(find.byKey(const Key('chat-photo')));
    await tester.pumpAndSettle();
    expect(media.uploads.single, startsWith('message-media/${conv.id}/photo-'));
    expect(messaging.calls.last, startsWith('send-photo:${conv.id}/photo-'));
    expect(messaging.calls.last, endsWith(':Au départ'));
    expect(find.text('Au départ'), findsOneWidget);
  });

  testWidgets('conversation de balade : mention « Balade », en-tête vers la '
      'fiche', (tester) async {
    final rides = FakeRidesRepository(
      currentUserId: alice.id,
      profiles: testProfiles,
    );
    final ride = rides.addRide(
      title: 'Kinkole',
      organizerId: bob.id,
      others: {alice.id: ParticipantStatus.confirmed},
    );
    final messaging = FakeMessagingRepository(
      currentUserId: alice.id,
      profiles: testProfiles,
    );
    final conv = messaging.addConversation(
      kind: ConversationKind.ride,
      title: 'Kinkole',
      rideId: ride.id,
    );
    final container = await pumpOnlineApp(
      tester,
      auth: signedInAs(alice),
      messaging: messaging,
      rides: rides,
    );
    await go(tester, container, AppRoutes.messages);
    expect(find.text('Balade'), findsOneWidget);
    await go(tester, container, AppRoutes.chat(conv.id));
    await tester.tap(find.byKey(const Key('chat-header')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('ride-detail-title')), findsOneWidget);
  });

  testWidgets('balade expirée : mention sur la fiche', (tester) async {
    final rides = FakeRidesRepository(
      currentUserId: alice.id,
      profiles: testProfiles,
    );
    final ride = rides.addRide(
      title: 'Jamais partie',
      organizerId: alice.id,
      status: RideStatus.expired,
    );
    final container = await pumpOnlineApp(
      tester,
      auth: signedInAs(alice),
      rides: rides,
    );
    await go(tester, container, AppRoutes.ride(ride.id));
    expect(find.byKey(const Key('ride-expired')), findsOneWidget);
    expect(find.text('Expirée'), findsWidgets);
  });
}
