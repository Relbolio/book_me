import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Stocke le sessionId d'un deep link en attente (post-login).
/// Quand un deep link arrive et l'utilisateur n'est pas connecte,
/// le sessionId est sauvegarde ici. Apres login, le router
/// verifie ce provider et reprend la resolution.
class PendingDeepLinkNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? value) => state = value;
  void clear() => state = null;
}

final pendingDeepLinkProvider =
    NotifierProvider<PendingDeepLinkNotifier, String?>(
  PendingDeepLinkNotifier.new,
);
