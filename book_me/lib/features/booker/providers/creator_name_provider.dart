import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/shared_providers.dart';

/// Nom du business du createur par userId (cache automatiquement par Riverpod)
final creatorNameProvider =
    FutureProvider.family<String, String>((ref, creatorId) async {
  final userService = ref.watch(userFirestoreServiceProvider);
  final profile = await userService.getCreatorProfile(creatorId);
  if (profile != null && profile.businessName.isNotEmpty) {
    return profile.businessName;
  }
  // Fallback sur le nom de l'utilisateur
  final user = await userService.getById(creatorId);
  if (user == null) return '…';
  return '${user.firstName} ${user.lastName}'.trim();
});
