import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/profile/data/profile_repository.dart';
import '../../l10n/generated/app_localizations.dart';
import 'drc_cities.dart';

/// Ville affichée pour les balades, événements, annonces et boutiques
/// (D-74) : ma ville par défaut, « Toute la RDC », ou une autre ville
/// (voyage). Choix commun à ces écrans, pour la session.
sealed class CityChoice {
  const CityChoice();
}

class MyCity extends CityChoice {
  const MyCity();
}

class AllCities extends CityChoice {
  const AllCities();
}

class OtherCity extends CityChoice {
  const OtherCity(this.name);
  final String name;
}

class CityChoiceController extends Notifier<CityChoice> {
  @override
  CityChoice build() => const MyCity();

  void set(CityChoice choice) => state = choice;
}

final cityChoiceProvider = NotifierProvider<CityChoiceController, CityChoice>(
  CityChoiceController.new,
);

/// Ma ville (profil), forme officielle ; `null` si inconnue.
final myCityProvider = Provider<String?>((ref) {
  final city = ref.watch(myProfileProvider).value?.city;
  return city == null || city.trim().isEmpty ? null : normalizeCity(city);
});

/// Ville à appliquer aux listes ; `null` : toute la RDC.
final browseCityProvider = Provider<String?>((ref) {
  return switch (ref.watch(cityChoiceProvider)) {
    MyCity() => ref.watch(myCityProvider),
    AllCities() => null,
    OtherCity(:final name) => name,
  };
});

/// Bouton « 📍 Kinshasa ▾ » qui ouvre le choix de la ville.
class CityFilterButton extends ConsumerWidget {
  const CityFilterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final city = ref.watch(browseCityProvider);
    return ActionChip(
      key: const Key('city-filter'),
      avatar: const Icon(Icons.place_outlined, size: 18),
      label: Text(city ?? l10n.cityAll),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => const _CityChoiceSheet(),
      ),
    );
  }
}

class _CityChoiceSheet extends ConsumerWidget {
  const _CityChoiceSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final mine = ref.watch(myCityProvider);
    final current = ref.watch(cityChoiceProvider);
    void pick(CityChoice c) {
      ref.read(cityChoiceProvider.notifier).set(c);
      Navigator.pop(context);
    }

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.7,
        child: ListView(
          children: [
            if (mine != null)
              ListTile(
                key: const Key('city-choice-mine'),
                leading: const Icon(Icons.home_outlined),
                title: Text(l10n.cityMine(mine)),
                selected: current is MyCity,
                onTap: () => pick(const MyCity()),
              ),
            ListTile(
              key: const Key('city-choice-all'),
              leading: const Icon(Icons.public),
              title: Text(l10n.cityAll),
              selected: current is AllCities,
              onTap: () => pick(const AllCities()),
            ),
            const Divider(),
            for (final c in drcCities)
              if (c != mine)
                ListTile(
                  key: Key('city-choice-$c'),
                  title: Text(c),
                  selected: current is OtherCity && current.name == c,
                  onTap: () => pick(OtherCity(c)),
                ),
          ],
        ),
      ),
    );
  }
}
