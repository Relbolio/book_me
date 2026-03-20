import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/routes/route_names.dart';
import '../../../core/providers/shared_providers.dart';
import '../../../data/Datamodel/enums/user_role.dart';
import '../../auth/providers/auth_provider.dart';

/// Resout la destination d'un deep link `/s/{sessionId}`
/// en fonction de l'etat d'authentification et du role utilisateur.
///
/// Logique de resolution (conforme au plan Step 10a) :
/// 1. Non connecte → RouteNames.login
/// 2. Session introuvable → route erreur
/// 3. Createur owner → vue createur (sessionDetail)
/// 4. Booker ou dual → vue reservant (sessionPage)
/// 5. Createur non-owner → ecran upgrade role
final deepLinkResolverProvider =
    FutureProvider.family<String, String>((ref, sessionId) async {
  // 1. Verifier l'authentification
  final profile = ref.read(currentUserProfileProvider).value;
  if (profile == null) return RouteNames.login;

  // 2. Charger la session depuis Firestore (attendre le resultat)
  try {
    final sessionService = ref.read(sessionFirestoreServiceProvider);
    final session = await sessionService.getById(sessionId);

    if (session == null) {
      debugPrint('[DeepLinkResolver] Session $sessionId introuvable');
      return RouteNames.creatorHome;
    }

    // 3. Si createur owner → vue createur
    if (session.creatorId == profile.id) {
      debugPrint('[DeepLinkResolver] Owner → sessionDetail');
      return '${RouteNames.sessionDetail}/$sessionId';
    }

    // 4. Si booker ou dual → vue reservant
    if (profile.role == UserRole.booker || profile.role == UserRole.dual) {
      debugPrint('[DeepLinkResolver] Booker/Dual → sessionPage');
      return '${RouteNames.sessionPage}/$sessionId';
    }

    // 5. Si createur non-owner → ecran upgrade role
    debugPrint('[DeepLinkResolver] Creator non-owner → roleUpgrade');
    return '${RouteNames.roleUpgrade}/$sessionId';
  } catch (e) {
    debugPrint('[DeepLinkResolver] Error: $e');
    return RouteNames.creatorHome;
  }
});
