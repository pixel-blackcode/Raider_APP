import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/geo/city_filter.dart';
import '../../auth/data/auth_providers.dart';
import '../domain/marketplace.dart';
import 'marketplace_repository.dart';

class ListingFilterController extends Notifier<ListingFilter> {
  @override
  ListingFilter build() => const ListingFilter();

  void set(ListingFilter filter) => state = filter;
}

final listingFilterProvider =
    NotifierProvider<ListingFilterController, ListingFilter>(
      ListingFilterController.new,
    );

final listingsProvider = FutureProvider.autoDispose<List<Listing>>((ref) async {
  final repo = ref.watch(marketplaceRepositoryProvider);
  final me = ref.watch(currentUserIdProvider);
  if (repo == null || me == null) return const [];
  final filter = ref.watch(listingFilterProvider);
  // Sans ville saisie dans les filtres : la ville choisie (ma ville par défaut).
  final city = filter.city.trim().isEmpty
      ? (ref.watch(browseCityProvider) ?? '')
      : filter.city;
  return repo.search(filter.copyWith(city: city), me: me);
});

final listingProvider = FutureProvider.autoDispose.family<Listing?, String>((
  ref,
  id,
) async {
  final repo = ref.watch(marketplaceRepositoryProvider);
  if (repo == null) return null;
  return repo.listing(id);
});
