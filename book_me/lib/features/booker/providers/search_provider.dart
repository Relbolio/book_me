import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/Datamodel/enums/sector.dart';

/// Etat de la recherche
class SearchState {
  final String query;
  final Sector? sector;
  final String? city;

  const SearchState({
    this.query = '',
    this.sector,
    this.city,
  });

  SearchState copyWith({
    String? query,
    Sector? sector,
    String? city,
  }) =>
      SearchState(
        query: query ?? this.query,
        sector: sector ?? this.sector,
        city: city ?? this.city,
      );
}

class SearchNotifier extends Notifier<SearchState> {
  @override
  SearchState build() => const SearchState();

  void updateQuery(String query) {
    state = state.copyWith(query: query);
  }

  void updateSector(Sector? sector) {
    state = state.copyWith(sector: sector);
  }

  void updateCity(String? city) {
    state = state.copyWith(city: city);
  }

  void clear() {
    state = const SearchState();
  }
}

final searchProvider = NotifierProvider<SearchNotifier, SearchState>(
  () => SearchNotifier(),
);

// TODO: Ajouter un provider de resultats de recherche
// qui combine les filtres et interroge Firestore
