import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/constants/app_constants.dart';
import '../../../core/extensions/string_ext.dart';
import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/enums/sector.dart';
import '../../../data/Datamodel/models/session.dart';

/// Mode de tri des resultats de recherche
enum SearchSortBy { relevance, rating, priceAsc, priceDesc, distance }

/// Fourchette de prix
enum PriceRange { all, under5000, from5000to15000, from15000to50000, over50000 }

/// Etat de la recherche
class SearchState {
  final String query;
  final Sector? sector;
  final String? city;
  final PriceRange priceRange;
  final double? minRating;
  final SearchSortBy sortBy;

  const SearchState({
    this.query = '',
    this.sector,
    this.city,
    this.priceRange = PriceRange.all,
    this.minRating,
    this.sortBy = SearchSortBy.relevance,
  });

  SearchState copyWith({
    String? query,
    Sector? sector,
    String? city,
    PriceRange? priceRange,
    double? minRating,
    SearchSortBy? sortBy,
    bool clearSector = false,
    bool clearCity = false,
    bool clearMinRating = false,
  }) =>
      SearchState(
        query: query ?? this.query,
        sector: clearSector ? null : (sector ?? this.sector),
        city: clearCity ? null : (city ?? this.city),
        priceRange: priceRange ?? this.priceRange,
        minRating: clearMinRating ? null : (minRating ?? this.minRating),
        sortBy: sortBy ?? this.sortBy,
      );

  /// Indique si des filtres actifs sont appliques
  bool get hasActiveFilters =>
      sector != null ||
      city != null && city!.isNotEmpty ||
      priceRange != PriceRange.all ||
      minRating != null ||
      sortBy != SearchSortBy.relevance;
}

class SearchNotifier extends Notifier<SearchState> {
  @override
  SearchState build() => const SearchState();

  void updateQuery(String query) {
    state = state.copyWith(query: query);
  }

  void updateSector(Sector? sector) {
    state = sector == null
        ? state.copyWith(clearSector: true)
        : state.copyWith(sector: sector);
  }

  void updateCity(String? city) {
    state = city == null || city.isEmpty
        ? state.copyWith(clearCity: true)
        : state.copyWith(city: city);
  }

  void updatePriceRange(PriceRange priceRange) {
    state = state.copyWith(priceRange: priceRange);
  }

  void updateMinRating(double? rating) {
    state = rating == null
        ? state.copyWith(clearMinRating: true)
        : state.copyWith(minRating: rating);
  }

  void updateSortBy(SearchSortBy sortBy) {
    state = state.copyWith(sortBy: sortBy);
  }

  void resetFilters() {
    state = SearchState(query: state.query);
  }

  void clear() {
    state = const SearchState();
  }
}

final searchProvider = NotifierProvider<SearchNotifier, SearchState>(
  () => SearchNotifier(),
);

/// Resultats de recherche pagines
class PaginatedSearchNotifier extends Notifier<AsyncValue<List<Session>>> {
  DocumentSnapshot? _lastDocument;
  bool _hasMore = true;

  @override
  AsyncValue<List<Session>> build() => const AsyncData([]);

  bool get hasMore => _hasMore;

  /// Charge la premiere page de resultats
  Future<void> search() async {
    state = const AsyncLoading();
    _lastDocument = null;
    _hasMore = true;

    try {
      final searchState = ref.read(searchProvider);
      final service = ref.read(sessionFirestoreServiceProvider);

      final snapshot = await service.searchPublicSessionsRaw(
        sector: searchState.sector,
        limit: AppConstants.searchPageSize,
      );

      if (snapshot == null || snapshot.docs.isEmpty) {
        state = const AsyncData([]);
        _hasMore = false;
        return;
      }

      _lastDocument = snapshot.docs.last;
      _hasMore = snapshot.docs.length >= AppConstants.searchPageSize;

      var results = snapshot.docs.map((d) => d.data()).toList();
      results = _applyClientFilters(results, searchState);
      state = AsyncData(results);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  /// Charge la page suivante
  Future<void> loadMore() async {
    if (!_hasMore || state is AsyncLoading) return;

    try {
      final searchState = ref.read(searchProvider);
      final service = ref.read(sessionFirestoreServiceProvider);

      final snapshot = await service.searchPublicSessionsRaw(
        sector: searchState.sector,
        limit: AppConstants.searchPageSize,
        startAfter: _lastDocument,
      );

      if (snapshot == null || snapshot.docs.isEmpty) {
        _hasMore = false;
        return;
      }

      _lastDocument = snapshot.docs.last;
      _hasMore = snapshot.docs.length >= AppConstants.searchPageSize;

      var newResults = snapshot.docs.map((d) => d.data()).toList();
      newResults = _applyClientFilters(newResults, searchState);

      final current = state.value ?? [];
      state = AsyncData([...current, ...newResults]);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  /// Filtres cote client (query, tri)
  /// Note V1 : les filtres priceRange et minRating necessitent des champs
  /// supplementaires sur le modele Session (averageRating, minPrice)
  /// qui seront ajoutes dans une evolution future.
  List<Session> _applyClientFilters(
    List<Session> sessions,
    SearchState searchState,
  ) {
    var filtered = sessions.toList();

    // Filtre par query (insensible a la casse et aux accents)
    if (searchState.query.isNotEmpty) {
      filtered = filtered.where((s) {
        return s.name.containsIgnoreDiacritics(searchState.query) ||
            (s.description?.containsIgnoreDiacritics(searchState.query) ??
                false);
      }).toList();
    }

    // Tri cote client
    switch (searchState.sortBy) {
      case SearchSortBy.relevance:
        break; // Ordre Firestore (createdAt desc)
      case SearchSortBy.rating:
        break; // TODO: trier par averageRating quand le champ existera
      case SearchSortBy.priceAsc:
        break; // TODO: trier par prix quand le champ existera
      case SearchSortBy.priceDesc:
        break; // TODO: trier par prix desc quand le champ existera
      case SearchSortBy.distance:
        break; // TODO: trier par distance quand la geoloc sera integree
    }

    return filtered;
  }
}

final paginatedSearchProvider =
    NotifierProvider<PaginatedSearchNotifier, AsyncValue<List<Session>>>(
  () => PaginatedSearchNotifier(),
);
