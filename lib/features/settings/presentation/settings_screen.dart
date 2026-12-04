import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/app_routes.dart';
import '../../../core/backend/backend_providers.dart';
import '../../../core/config/app_config.dart';
import '../../../core/push/push_service.dart';
import '../../../core/sound/alert_sound.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/theme_mode_controller.dart';
import '../../../core/widgets/backend_status_card.dart';
import '../../../core/widgets/developer_signature.dart';
import '../../../core/widgets/dialogs.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../sos/data/emergency.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final themeMode = ref.watch(themeModeProvider);
    final config = ref.watch(appConfigProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          SectionHeader(title: l10n.settingsAppearance),
          SegmentedButton<ThemeMode>(
            key: const Key('theme-mode-selector'),
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                icon: const Icon(Icons.brightness_auto_outlined),
                label: Text(l10n.settingsThemeSystem),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: const Icon(Icons.light_mode_outlined),
                label: Text(l10n.settingsThemeLight),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: const Icon(Icons.dark_mode_outlined),
                label: Text(l10n.settingsThemeDark),
              ),
            ],
            selected: {themeMode},
            onSelectionChanged: (selection) =>
                ref.read(themeModeProvider.notifier).setMode(selection.first),
          ),
          SectionHeader(title: l10n.settingsNotifications),
          SwitchListTile(
            key: const Key('settings-sounds'),
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.volume_up_outlined),
            title: Text(l10n.settingsSounds),
            subtitle: Text(l10n.settingsSoundsHint),
            value: ref.watch(soundsEnabledProvider),
            onChanged: (v) => ref.read(soundsEnabledProvider.notifier).set(v),
          ),
          if (kIsWeb) const _WebPushTile(),
          SectionHeader(title: l10n.settingsSafety),
          ListTile(
            key: const Key('settings-emergency-number'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.phone_in_talk_outlined),
            title: Text(l10n.settingsEmergencyNumber),
            subtitle: Text(
              '${ref.watch(emergencyNumberProvider)} · '
              '${l10n.settingsEmergencyNumberHint}',
            ),
            trailing: const Icon(Icons.edit_outlined),
            onTap: () async {
              final value = await showTextPrompt(
                context,
                title: l10n.settingsEmergencyNumber,
                label: l10n.settingsEmergencyNumber,
                confirmLabel: l10n.actionSave,
                maxLength: 16,
                initialValue: ref.read(emergencyNumberProvider),
                keyboardType: TextInputType.phone,
              );
              if (value == null) return;
              final ok = await ref
                  .read(emergencyNumberProvider.notifier)
                  .set(value);
              if (!ok && context.mounted) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(l10n.settingsEmergencyNumberInvalid),
                    ),
                  );
              }
            },
          ),
          SectionHeader(title: l10n.feedbackSection),
          ListTile(
            key: const Key('settings-guide'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.menu_book_outlined),
            title: Text(l10n.guideTitle),
            subtitle: Text(l10n.guideSubtitle),
            trailing: const Icon(Icons.open_in_new),
            onTap: () =>
                ref.read(externalActionsProvider).openUrl(AppConfig.guideUrl),
          ),
          ListTile(
            key: const Key('settings-feedback'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.feedback_outlined),
            title: Text(l10n.feedbackTitle),
            subtitle: Text(l10n.feedbackSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.feedback),
          ),
          SectionHeader(title: l10n.settingsServer),
          const BackendStatusCard(),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.environmentLabel(config.environment.code),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Text(
            l10n.buildLabel(AppConfig.buildId),
            key: const Key('settings-build'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          SectionHeader(title: l10n.settingsAbout),
          Text(l10n.settingsAboutBody),
          const SizedBox(height: AppSpacing.sm),
          const DeveloperSignature(onDark: false),
          ListTile(
            key: const Key('settings-privacy'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.privacy_tip_outlined),
            title: Text(l10n.legalPrivacy),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => ref
                .read(externalActionsProvider)
                .openUrl(AppConfig.privacyPolicyUrl),
          ),
          ListTile(
            key: const Key('settings-terms'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.gavel_outlined),
            title: Text(l10n.legalTerms),
            trailing: const Icon(Icons.open_in_new),
            onTap: () =>
                ref.read(externalActionsProvider).openUrl(AppConfig.termsUrl),
          ),
          if (AppConfig.contactEmail.isNotEmpty)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.mail_outline),
              title: Text(l10n.legalContact),
              subtitle: const Text(AppConfig.contactEmail),
            ),
        ],
      ),
    );
  }
}

/// Version web (PWA) : activer les notifications sur ce navigateur. Le
/// bouton est nécessaire sur iPhone (Safari n'affiche la demande qu'après
/// un geste, et seulement si l'application est ajoutée à l'écran d'accueil).
class _WebPushTile extends ConsumerStatefulWidget {
  const _WebPushTile();

  @override
  ConsumerState<_WebPushTile> createState() => _WebPushTileState();
}

class _WebPushTileState extends ConsumerState<_WebPushTile> {
  bool _busy = false;
  bool? _enabled;
  String? _error;

  Future<void> _enable() async {
    setState(() => _busy = true);
    final failure = await ref.read(pushRegistrarProvider).enable();
    if (!mounted) return;
    setState(() {
      _busy = false;
      _enabled = failure == null;
      _error = failure?.kind == 'error' ? failure!.detail : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final available = FirebasePushMessaging.webPushConfigured;
    return ListTile(
      key: const Key('settings-web-push'),
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.notifications_active_outlined),
      title: Text(l10n.settingsWebPush),
      subtitle: Text(
        !available
            ? l10n.settingsWebPushUnavailable
            : _enabled == true
            ? l10n.settingsWebPushOn
            : _error != null
            ? l10n.settingsWebPushError(_error!)
            : _enabled == false
            ? l10n.settingsWebPushRefused
            : l10n.settingsWebPushHint,
      ),
      trailing: !available || _enabled == true
          ? null
          : _busy
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : FilledButton(
              key: const Key('settings-web-push-enable'),
              onPressed: _enable,
              child: Text(l10n.settingsWebPushEnable),
            ),
    );
  }
}
