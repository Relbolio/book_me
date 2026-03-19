import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../config/routes/route_names.dart';

/// Index des onglets du bottom tab bar createur
/// 0=Accueil, 1=Reservations, [FAB], 2=Stats, 3=Profil
class CreatorTabNavigation {
  CreatorTabNavigation._();

  /// Navigue vers l'ecran correspondant a l'onglet selectionne
  static void onTabTap(BuildContext context, int index) {
    final route = switch (index) {
      0 => RouteNames.creatorHome,
      1 => RouteNames.reservationsList,
      2 => RouteNames.dashboard,
      3 => RouteNames.creatorProfile,
      _ => null,
    };
    if (route == null) return;

    // Si on est deja sur la route, ne pas re-naviguer
    final currentLocation = GoRouterState.of(context).matchedLocation;
    if (currentLocation == route) return;

    context.go(route);
  }

  /// Action du FAB central — creer une session
  static void onFabTap(BuildContext context) {
    context.push(RouteNames.sessionCreate);
  }

  /// Determine l'index actif selon la route courante
  static int currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    if (location.startsWith(RouteNames.reservationsList)) return 1;
    if (location.startsWith(RouteNames.dashboard)) return 2;
    if (location.startsWith(RouteNames.creatorProfile)) return 3;
    return 0; // defaut = accueil
  }
}
