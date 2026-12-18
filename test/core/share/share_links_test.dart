import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:rider_group/core/share/incoming_links.dart';
import 'package:rider_group/core/share/share_links.dart';

const id = '11111111-2222-4333-8444-555555555555';

void main() {
  group('ShareLinks', () {
    test('liens courts par type de contenu', () {
      expect(
        ShareLinks.link(ShareKind.club, id).toString(),
        'https://go.ridergroup.app/c/$id',
      );
      expect(
        ShareLinks.link(ShareKind.ride, id, base: 'https://x.test/').toString(),
        'https://x.test/b/$id',
      );
      expect(ShareLinks.link(ShareKind.post, id).path, '/p/$id');
    });

    test('lien reçu → écran de l\'application', () {
      expect(
        ShareLinks.routeFor(Uri.parse('https://go.ridergroup.app/c/$id')),
        '/clubs/$id',
      );
      expect(
        ShareLinks.routeFor(Uri.parse('https://GO.ridergroup.app/b/$id/')),
        '/balades/$id',
      );
      expect(
        ShareLinks.routeFor(Uri.parse('https://go.ridergroup.app/p/$id?x=1')),
        '/publications/$id',
      );
    });

    test('liens étrangers ou mal formés ignorés', () {
      for (final raw in [
        'https://evil.test/c/$id',
        'http://go.ridergroup.app/c/$id',
        'https://go.ridergroup.app/c/pas-un-id',
        'https://go.ridergroup.app/z/$id',
        'https://go.ridergroup.app/c/$id/modifier',
        'com.ridergroup.ridergroup://auth-callback?code=abc',
      ]) {
        expect(ShareLinks.routeFor(Uri.parse(raw)), isNull, reason: raw);
      }
    });
  });

  group('IncomingLinks', () {
    test('ouvre l\'écran des liens partagés, ignore les autres', () async {
      final opened = <String>[];
      final controller = StreamController<Uri>();
      final links = IncomingLinks(open: opened.add)
        ..start(source: controller.stream);
      controller
        ..add(Uri.parse('https://go.ridergroup.app/b/$id'))
        ..add(Uri.parse('com.ridergroup.ridergroup://auth-callback'));
      await Future<void>.delayed(Duration.zero);
      expect(opened, ['/balades/$id']);
      links.stop();
      await controller.close();
    });
  });
}
