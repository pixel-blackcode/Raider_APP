// Captures d'écran de démonstration (données fictives).
// Lancer : flutter test test_screenshots/app_screenshots_test.dart
// Les PNG sont écrits dans build/screenshots/.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rider_group/app/router/app_router.dart';
import 'package:rider_group/app/router/app_routes.dart';
import 'package:rider_group/core/media/media_repository.dart';
import 'package:rider_group/features/badges/domain/badges.dart';
import 'package:rider_group/features/clubs/domain/club.dart';
import 'package:rider_group/features/community/domain/community.dart';
import 'package:rider_group/features/events/domain/moto_event.dart';
import 'package:rider_group/features/garage/domain/garage.dart';
import 'package:rider_group/features/marketplace/domain/marketplace.dart';
import 'package:rider_group/features/messages/domain/messaging.dart';
import 'package:rider_group/features/profile/domain/profile.dart';
import 'package:rider_group/features/rides/domain/ride.dart';

import '../test/helpers/fakes.dart';
import '../test/helpers/signed_in_app.dart';

const _fontDir = '/opt/flutter-sdk/flutter/bin/cache/artifacts/material_fonts';

Future<void> _loadFonts() async {
  Future<ByteData> f(String p) async =>
      ByteData.view((await File(p).readAsBytes()).buffer);
  await (FontLoader(
    'MaterialIcons',
  )..addFont(f('$_fontDir/MaterialIcons-Regular.otf'))).load();
  final barlow = FontLoader('BarlowCondensed');
  for (final w in ['600', '700', '800']) {
    barlow.addFont(f('assets/fonts/BarlowCondensed-$w.ttf'));
  }
  await barlow.load();
  // Police par défaut des tests (« FlutterTest ») : Roboto + secours
  // (flèches, émojis) comme sur un vrai téléphone.
  // Émojis monochromes (Noto Emoji, OFL) : le moteur de test ne dessine
  // pas les émojis couleur. Fichier converti depuis @fontsource/noto-emoji.
  final emojiFile = Platform.environment['EMOJI_FONT'];
  final fallback = [
    emojiFile ?? '/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf',
  ];
  final emoji = FontLoader('Noto Color Emoji');
  for (final fb in fallback) {
    emoji.addFont(f(fb));
  }
  await emoji.load();
  for (final family in ['Roboto']) {
    final l = FontLoader(family);
    for (final w in ['Regular', 'Medium', 'Bold', 'Black', 'Light']) {
      l.addFont(f('$_fontDir/Roboto-$w.ttf'));
    }
    await l.load();
  }
}

final _images = <String, MemoryImage>{};

class _ShotMedia extends FakeMediaRepository {
  @override
  ImageProvider? imageProvider(MediaBucket bucket, String? path) =>
      path == null ? null : _images[path.split('/').last];
}

Profile _p(
  String id,
  String name,
  String user,
  String city,
  int avatar, {
  bool verified = false,
}) => Profile(
  id: id,
  username: user,
  displayName: name,
  city: city,
  avatarPath: '$id/avatar$avatar.jpg',
  bio: id == 'me'
      ? 'Motard depuis 2015 · Yamaha MT-07 · Sorties du dimanche à Kinkole'
      : null,
  verifiedAt: verified ? DateTime(2026, 6) : null,
  verifiedUntil: verified ? DateTime(2027, 6) : null,
);

final me = _p(
  'me',
  'Patrick Mbuyi',
  'patrick_mbuyi',
  'Kinshasa',
  1,
  verified: true,
);
final christelle = _p(
  'christelle',
  'Christelle Mukendi',
  'christelle_m',
  'Kinshasa',
  2,
);
final junior = _p(
  'junior',
  'Junior Ilunga',
  'junior.ilunga',
  'Kinshasa',
  3,
  verified: true,
);
final sarah = _p('sarah', 'Sarah Tshibanda', 'sarah_t', 'Lubumbashi', 4);
final didier = _p('didier', 'Didier Kasongo', 'didier_k', 'Kinshasa', 3);

final profiles = {
  for (final p in [me, christelle, junior, sarah, didier]) p.id: p,
};

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 300));
  }
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 400)),
  );
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 300));
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _settle(tester);
  final view = tester.binding.renderViews.first;
  final layer = view.debugLayer! as OffsetLayer;
  final bytes = await tester.runAsync(() async {
    final image = await layer.toImage(Offset.zero & tester.view.physicalSize);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  });
  final file = File('build/screenshots/$name.png');
  file.parent.createSync(recursive: true);
  file.writeAsBytesSync(bytes!);
}

void main() {
  testWidgets('captures', (tester) async {
    // Les sauts directs entre onglets (go) font coexister deux boutons
    // flottants le temps d'une transition : sans effet sur les captures.
    final onError = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.toString().contains('multiple heroes')) onError?.call(d);
    };
    addTearDown(() => FlutterError.onError = onError);
    await tester.runAsync(() async {
      await _loadFonts();
      for (final f in Directory('test_screenshots/images').listSync()) {
        final name = f.uri.pathSegments.last;
        final img = MemoryImage(File(f.path).readAsBytesSync());
        _images[name] = img;
        final done = Future<void>(() {});
        final stream = img.resolve(ImageConfiguration.empty);
        await Future.any([
          done.then((_) async {
            final c = <bool>[];
            stream.addListener(ImageStreamListener((_, _) => c.add(true)));
            while (c.isEmpty) {
              await Future<void>.delayed(const Duration(milliseconds: 20));
            }
          }),
          Future<void>.delayed(const Duration(seconds: 5)),
        ]);
      }
    });

    final now = DateTime.now().toUtc();
    final auth = signedInAs(me);

    final clubs = FakeClubsRepository(currentUserId: 'me', profiles: profiles);
    final kin = clubs.addClub(
      name: 'Kin Riders',
      ownerId: 'me',
      verified: true,
      members: {
        'junior': ClubRole.admin,
        'christelle': ClubRole.moderator,
        'didier': ClubRole.member,
      },
    );
    clubs.clubs[kin.id] = Club(
      id: kin.id,
      name: 'Kin Riders',
      city: 'Kinshasa',
      description:
          'Le club des passionnés de moto de Kinshasa. Sorties chaque '
          'dimanche, entraide et sécurité avant tout.',
      visibility: ClubVisibility.public,
      joinPolicy: ClubJoinPolicy.open,
      isListed: true,
      ownerId: 'me',
      memberCount: 48,
      verifiedAt: DateTime(2026, 5),
      logoPath: 'club/avatar1.jpg',
      coverPath: 'club/road2.jpg',
    );
    clubs.addClub(
      name: 'Lushi Bikers',
      ownerId: 'sarah',
      members: {'me': ClubRole.member},
    );
    clubs.addClub(
      name: 'Regroupement Matete',
      ownerId: 'junior',
      isRegroupement: true,
      members: {'me': ClubRole.member},
    );
    clubs.addClub(name: 'Bandal Moto Club', ownerId: 'didier', verified: true);

    final rides = FakeRidesRepository(currentUserId: 'me', profiles: profiles);
    final r1 = rides.addRide(
      title: 'Sortie Kinkole au coucher du soleil',
      organizerId: 'me',
      clubId: kin.id,
      clubName: 'Kin Riders',
      startsAt: DateTime.utc(2026, 12, 6, 15),
      maxParticipants: 30,
      others: {
        'junior': ParticipantStatus.confirmed,
        'christelle': ParticipantStatus.confirmed,
        'didier': ParticipantStatus.confirmed,
      },
    );
    rides.covers[r1.id] = 'rides/road1.jpg';
    final r2 = rides.addRide(
      title: 'Kinshasa – Matadi (2 jours)',
      organizerId: 'junior',
      startsAt: DateTime.utc(2026, 12, 12, 5),
      others: {'me': ParticipantStatus.confirmed},
    );
    rides.covers[r2.id] = 'rides/road3.jpg';
    final r3 = rides.addRide(
      title: 'Balade de nuit sur le boulevard',
      organizerId: 'christelle',
      startsAt: DateTime.utc(2026, 12, 10, 19),
    );
    rides.covers[r3.id] = 'rides/road2.jpg';

    final community = FakeCommunityRepository(
      currentUserId: 'me',
      profiles: profiles,
    );
    community.posts.addAll([
      Post(
        id: 'p1',
        authorId: 'junior',
        authorName: 'Junior Ilunga',
        authorAvatar: 'junior/avatar3.jpg',
        clubId: kin.id,
        clubName: 'Kin Riders',
        audience: PostAudience.public,
        body:
            'Magnifique sortie hier vers Kinkole 🔥 Merci à tous pour la '
            'discipline dans le convoi. Prochaine étape : Matadi !',
        mediaPaths: const ['posts/road1.jpg'],
        createdAt: now.subtract(const Duration(hours: 2)),
        commentCount: 12,
        reactions: const {
          ReactionKind.fire: 34,
          ReactionKind.like: 21,
          ReactionKind.respect: 8,
        },
        myReaction: ReactionKind.fire,
      ),
      Post(
        id: 'p2',
        authorId: 'christelle',
        authorName: 'Christelle Mukendi',
        authorAvatar: 'christelle/avatar2.jpg',
        audience: PostAudience.public,
        body:
            'Rappel sécurité : casque, gants et gilet réfléchissant pour la '
            'balade de nuit de jeudi. On roule ensemble, on rentre ensemble 🏍️',
        mediaPaths: const ['posts/road2.jpg'],
        createdAt: now.subtract(const Duration(hours: 5)),
        commentCount: 4,
        reactions: const {ReactionKind.like: 17, ReactionKind.respect: 6},
      ),
    ]);

    final messaging = FakeMessagingRepository(
      currentUserId: 'me',
      profiles: profiles,
    );
    final clubConv = messaging.addConversation(
      kind: ConversationKind.club,
      title: 'Kin Riders',
      clubId: kin.id,
      memberIds: {'junior', 'christelle', 'didier'},
    );
    messaging.addMessage(
      clubConv.id,
      'junior',
      'Rendez-vous 16 h au rond-point Victoire 👍',
    );
    messaging.addMessage(
      clubConv.id,
      'christelle',
      'Je ramène deux casques en plus.',
    );
    messaging.addMessage(
      clubConv.id,
      'me',
      'Parfait ! Pensez au plein avant le départ.',
    );
    messaging.addMessage(clubConv.id, 'didier', 'Je serai là avec ma Honda 🔥');
    final dm = messaging.addConversation(
      title: 'Sarah Tshibanda',
      otherUserId: 'sarah',
    );
    messaging.addMessage(dm.id, 'sarah', 'Ton casque LS2 est toujours dispo ?');
    final rideConv = messaging.addConversation(
      kind: ConversationKind.ride,
      title: 'Kinshasa – Matadi (2 jours)',
      rideId: r2.id,
      memberIds: {'junior'},
    );
    messaging.addMessage(rideConv.id, 'junior', 'Départ 6 h précises samedi.');

    final market = FakeMarketplaceRepository(
      currentUserId: 'me',
      profiles: profiles,
    );
    market.add(
      sellerId: 'sarah',
      title: 'Yamaha MT-07 2021 – 14 800 km',
      category: ListingCategory.motorcycle,
      price: 6500,
      mediaPaths: const ['l/bike.jpg'],
      sellerVerified: true,
    );
    market.add(
      sellerId: 'didier',
      title: 'Blouson moto renforcé taille L',
      category: ListingCategory.protection,
      price: 95,
      mediaPaths: const ['l/jacket.jpg'],
    );
    market.add(
      sellerId: 'me',
      title: 'Casque LS2 intégral – comme neuf',
      price: 120,
      mediaPaths: const ['l/helmet.jpg'],
      sellerVerified: true,
    );

    final events = FakeEventsRepository();
    events.events['e1'] = MotoEvent(
      id: 'e1',
      clubId: kin.id,
      clubName: 'Kin Riders',
      title: 'Grand rassemblement moto de Kinshasa',
      description: 'Exposition, parade et concours du plus beau deux-roues.',
      startsAt: DateTime.utc(2026, 12, 19, 9),
      placeName: 'Stade des Martyrs',
      city: 'Kinshasa',
      coverPath: 'events/road3.jpg',
      attendeeCount: 214,
      iAmGoing: true,
    );

    final garage = FakeGarageRepository();
    await tester.runAsync(() async {
      await garage.saveMotorcycle(
        null,
        const MotorcycleDraft(
          brand: 'Yamaha',
          model: 'MT-07',
          odometerKm: 14800,
        ),
      );
      await garage.saveMotorcycle(
        null,
        const MotorcycleDraft(
          brand: 'Honda',
          model: 'CB 125F',
          odometerKm: 3200,
        ),
      );
    });

    final badges = FakeBadgesRepository()
      ..mine.addAll([
        RiderBadge(
          code: 'ride_of_month',
          title: 'Meilleure balade du mois · novembre 2026',
          period: '2026-11',
          earned: true,
          awardedAt: now,
        ),
        RiderBadge(
          code: 'road_500',
          title: 'Grand voyageur',
          description: 'Une balade de 500 km',
          earned: true,
          awardedAt: now,
        ),
        const RiderBadge(
          code: 'loyal',
          title: 'Fidèle',
          description: '10 balades terminées',
          earned: false,
          progress: 7,
          target: 10,
        ),
      ])
      ..challengeList.addAll([
        Challenge(
          id: 'ch-1',
          title: 'Plus longue balade',
          description: 'Une balade de 1 000 km ce mois-ci',
          metric: 'ride_distance',
          target: 1000,
          startsOn: now.subtract(const Duration(days: 3)),
          endsOn: now.add(const Duration(days: 9)),
          progress: 620,
          completed: false,
        ),
      ]);

    final notifications = FakeNotificationsRepository()
      ..add(
        'ride_joined',
        actorId: 'christelle',
        actorName: 'Christelle Mukendi',
        rideId: r1.id,
        rideTitle: r1.title,
      );

    // Téléphone : 390 × 844 points, écran 3x (1170 × 2532 px).
    final container = await pumpOnlineApp(
      tester,
      auth: auth,
      clubs: clubs,
      profiles: FakeProfileRepository(profiles.values),
      media: _ShotMedia(),
      rides: rides,
      community: community,
      messaging: messaging,
      marketplace: market,
      events: events,
      garage: garage,
      badges: badges,
      notifications: notifications,
    );
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    await tester.pump();

    final router = container.read(routerProvider);
    final shots = <String, String>{
      '01_accueil': AppRoutes.home,
      '02_balades': AppRoutes.rides,
      '03_detail_balade': AppRoutes.ride(r1.id),
      '04_clubs': AppRoutes.clubs,
      '05_detail_club': AppRoutes.club(kin.id),
      '06_messages': AppRoutes.messages,
      '07_discussion_club': AppRoutes.chat(clubConv.id),
      '08_marketplace': AppRoutes.marketplace,
      '09_evenements': AppRoutes.events,
      '10_garage': AppRoutes.garage,
      '11_badges': AppRoutes.badges,
      '12_profil': AppRoutes.profile,
      '13_mode_solo': AppRoutes.solo,
    };
    for (final e in shots.entries) {
      router.go(e.value);
      await _shot(tester, e.key);
    }
  });
}
