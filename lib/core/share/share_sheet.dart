import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/generated/app_localizations.dart';
import 'share_links.dart';

/// Partage d'un club, d'une balade ou d'une publication (D-84).
///
/// Sur téléphone : menu de partage du système (WhatsApp, Facebook…).
/// Sur la version web : WhatsApp, Facebook, copie du lien, ou le menu du
/// navigateur quand il en a un.
Future<void> shareContent(
  BuildContext context, {
  required ShareKind kind,
  required String id,
  required String message,
}) async {
  final link = ShareLinks.link(kind, id);
  final text = '$message\n$link';
  if (!kIsWeb) {
    await _systemShare(context, text);
    return;
  }
  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheet) => _WebShareSheet(text: text, link: link),
  );
}

Future<void> _systemShare(BuildContext context, String text) async {
  final box = context.findRenderObject() as RenderBox?;
  final origin = box != null && box.hasSize
      ? box.localToGlobal(Offset.zero) & box.size
      : null;
  try {
    await SharePlus.instance.share(
      ShareParams(text: text, sharePositionOrigin: origin),
    );
  } catch (_) {
    if (context.mounted) await _copy(context, text);
  }
}

Future<void> _copy(BuildContext context, String text) async {
  await Clipboard.setData(ClipboardData(text: text));
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).shareLinkCopied)),
    );
}

class _WebShareSheet extends StatelessWidget {
  const _WebShareSheet({required this.text, required this.link});

  final String text;
  final Uri link;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    Future<void> open(Uri uri) async {
      Navigator.of(context).pop();
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                l10n.shareTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            ListTile(
              key: const Key('share-whatsapp'),
              leading: const Icon(Icons.chat_outlined),
              title: Text(l10n.shareWhatsApp),
              onTap: () => open(Uri.https('wa.me', '/', {'text': text})),
            ),
            ListTile(
              key: const Key('share-facebook'),
              leading: const Icon(Icons.facebook_outlined),
              title: Text(l10n.shareFacebook),
              onTap: () => open(
                Uri.https('www.facebook.com', '/sharer/sharer.php', {
                  'u': link.toString(),
                }),
              ),
            ),
            ListTile(
              key: const Key('share-copy'),
              leading: const Icon(Icons.link),
              title: Text(l10n.shareCopyLink),
              onTap: () async {
                Navigator.of(context).pop();
                await Clipboard.setData(ClipboardData(text: link.toString()));
                messenger
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text(l10n.shareLinkCopied)));
              },
            ),
            ListTile(
              key: const Key('share-more'),
              leading: const Icon(Icons.ios_share),
              title: Text(l10n.shareMore),
              onTap: () async {
                Navigator.of(context).pop();
                try {
                  await SharePlus.instance.share(ShareParams(text: text));
                } catch (_) {
                  await Clipboard.setData(ClipboardData(text: text));
                  messenger
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(content: Text(l10n.shareLinkCopied)),
                    );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
