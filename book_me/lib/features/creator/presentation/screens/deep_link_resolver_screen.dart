import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../core/providers/pending_deep_link_provider.dart';
import '../../../../core/providers/shared_providers.dart';
import '../../../../data/Datamodel/enums/user_role.dart';
import '../../../auth/providers/auth_provider.dart';

/// Ecran intermediaire de resolution deep link.
/// Charge la session, compare le profil connecte, et navigue
/// vers la bonne destination selon le plan Step 10a.
class DeepLinkResolverScreen extends ConsumerStatefulWidget {
  const DeepLinkResolverScreen({super.key, required this.sessionId});

  final String sessionId;

  @override
  ConsumerState<DeepLinkResolverScreen> createState() =>
      _DeepLinkResolverScreenState();
}

class _DeepLinkResolverScreenState
    extends ConsumerState<DeepLinkResolverScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _resolve());
  }

  Future<void> _resolve() async {
    final profile = ref.read(currentUserProfileProvider).value;

    // 1. Non connecte → sauvegarder le deep link et rediriger vers login
    if (profile == null) {
      debugPrint('[DeepLink] Non connecte → login (pending=${widget.sessionId})');
      ref.read(pendingDeepLinkProvider.notifier).set(widget.sessionId);
      if (mounted) context.go(RouteNames.login);
      return;
    }

    debugPrint('[DeepLink] Profile: id=${profile.id}, role=${profile.role}');

    // 2. Charger la session directement depuis Firestore (pas de cache)
    try {
      final sessionService = ref.read(sessionFirestoreServiceProvider);
      final session = await sessionService.getById(widget.sessionId);

      if (session == null) {
        debugPrint('[DeepLink] Session ${widget.sessionId} introuvable');
        if (mounted) context.go(RouteNames.creatorHome);
        return;
      }

      debugPrint('[DeepLink] Session: creatorId=${session.creatorId}');
      debugPrint('[DeepLink] Match owner: ${session.creatorId == profile.id}');

      String target;

      // 3. Createur owner → vue createur
      if (session.creatorId == profile.id) {
        target = '${RouteNames.sessionDetail}/${widget.sessionId}';
        debugPrint('[DeepLink] → sessionDetail (owner)');
      }
      // 4. Booker ou dual → vue reservant
      else if (profile.role == UserRole.booker ||
          profile.role == UserRole.dual) {
        target = '${RouteNames.sessionPage}/${widget.sessionId}';
        debugPrint('[DeepLink] → sessionPage (booker/dual)');
      }
      // 5. Createur non-owner → ecran upgrade role
      else {
        target = '${RouteNames.roleUpgrade}/${widget.sessionId}';
        debugPrint('[DeepLink] → roleUpgrade (creator non-owner)');
      }

      if (mounted) context.go(target);
    } catch (e) {
      debugPrint('[DeepLink] Error: $e');
      if (mounted) context.go(RouteNames.creatorHome);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: AppColors.blue),
            const SizedBox(height: 16),
            Text(
              context.l10n.deepLinkLoading,
              style: AppTextStyles.bodySm(context),
            ),
          ],
        ),
      ),
    );
  }
}
