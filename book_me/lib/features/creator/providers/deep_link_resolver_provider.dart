import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../config/routes/route_names.dart';
import '../../../data/Datamodel/enums/user_role.dart';
import '../../auth/providers/auth_provider.dart';
import 'creator_sessions_provider.dart';

/// Resout la destination d'un deep link `/s/{sessionId}`
/// en fonction de l'etat d'authentification et du role utilisateur.
///
/// Retourne le chemin de route cible :
/// - RouteNames.login si non connecte
/// - RouteNames.sessionDetail/:id si createur owner
/// - RouteNames.sessionPage/:id si booker ou dual
/// - /deep-link/upgrade/:id si createur non-owner
final deepLinkResolverProvider =
    FutureProvider.family<String, String>((ref, sessionId) async {
  // 1. Verifier l'authentification
  final profile = ref.read(currentUserProfileProvider).value;
  if (profile == null) return RouteNames.login;

  // 2. Charger la session
  final sessionAsync = ref.read(sessionDetailProvider(sessionId));
  final session = sessionAsync.value;
  if (session == null) return '${RouteNames.sessionDetail}/$sessionId';

  // 3. Si createur owner → vue createur
  if (session.creatorId == profile.id) {
    return '${RouteNames.sessionDetail}/$sessionId';
  }

  // 4. Si booker ou dual → vue reservant
  if (profile.role == UserRole.booker || profile.role == UserRole.dual) {
    return '${RouteNames.sessionPage}/$sessionId';
  }

  // 5. Si createur non-owner → ecran upgrade
  return '${RouteNames.roleUpgrade}/$sessionId';
});
