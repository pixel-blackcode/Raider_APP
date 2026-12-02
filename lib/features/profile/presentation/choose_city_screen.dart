import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/error_messages.dart';
import '../../../core/geo/drc_cities.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/city_field.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../data/profile_repository.dart';
import '../domain/profile.dart';

/// Écran obligatoire, une seule fois : « Dans quelle ville roulez-vous ? »
/// (D-74). Les balades, événements et annonces s'affichent d'après elle.
class ChooseCityScreen extends ConsumerStatefulWidget {
  const ChooseCityScreen({super.key, required this.profile});

  final Profile profile;

  @override
  ConsumerState<ChooseCityScreen> createState() => _ChooseCityScreenState();
}

class _ChooseCityScreenState extends ConsumerState<ChooseCityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _city = TextEditingController();
  var _busy = false;

  @override
  void dispose() {
    _city.dispose();
    super.dispose();
  }

  Future<void> _save([String? picked]) async {
    if (picked != null) _city.text = picked;
    if (!_formKey.currentState!.validate()) return;
    final p = widget.profile;
    setState(() => _busy = true);
    try {
      await ref
          .read(profileRepositoryProvider)!
          .updateProfile(
            p.id,
            ProfileUpdate(
              username: p.username,
              displayName: p.displayName,
              city: normalizeCity(_city.text),
              bio: p.bio,
            ),
          );
      ref.invalidate(myProfileProvider);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(describeError(context, error))),
          );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      key: const Key('choose-city'),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Icon(Icons.place, size: 56, color: theme.colorScheme.primary),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.chooseCityTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(l10n.chooseCityBody, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                alignment: WrapAlignment.center,
                children: [
                  for (final c in drcCities.take(8))
                    ActionChip(
                      key: Key('choose-city-$c'),
                      label: Text(c),
                      onPressed: _busy ? null : () => _save(c),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              CityField(
                controller: _city,
                fieldKey: const Key('choose-city-field'),
                decoration: InputDecoration(labelText: l10n.chooseCityOther),
                validator: (v) => (v ?? '').trim().length < 2
                    ? l10n.chooseCityRequired
                    : null,
              ),
              const SizedBox(height: AppSpacing.md),
              FilledButton(
                key: const Key('choose-city-save'),
                onPressed: _busy ? null : _save,
                child: Text(l10n.actionSave),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
