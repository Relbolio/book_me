import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../config/routes/route_names.dart';

/// Index des onglets du bottom tab bar reservant
/// 0=Accueil, 1=Reservations, [FAB], 2=Favoris, 3=Profil
class BookerTabNavigation {
  BookerTabNavigation._();

  /// Navigue vers l'ecran correspondant a l'onglet selectionne
  static void onTabTap(BuildContext context, int index) {
    final route = switch (index) {
      0 => RouteNames.bookerHome,
      1 => RouteNames.myReservations,
      2 => RouteNames.favorites,
      3 => RouteNames.bookerProfile,
      _ => null,
    };
    if (route == null) return;

    final currentLocation = GoRouterState.of(context).matchedLocation;
    if (currentLocation == route) return;

    context.go(route);
  }

  /// Action du FAB central — ouvrir la recherche
  static void onFabTap(BuildContext context) {
    context.push(RouteNames.searchResults);
  }

  /// Determine l'index actif selon la route courante
  static int currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    if (location.startsWith(RouteNames.myReservations)) return 1;
    if (location.startsWith(RouteNames.favorites)) return 2;
    if (location.startsWith(RouteNames.bookerProfile)) return 3;
    return 0;
  }
}
