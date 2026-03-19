import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../core/providers/pending_deep_link_provider.dart';
import '../../../auth/providers/auth_provider.dart';
import '../../providers/deep_link_resolver_provider.dart';

/// Ecran intermediaire de resolution deep link.
/// Affiche un loader pendant la resolution, puis navigue.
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

    // Non connecte → sauvegarder le deep link et rediriger vers login
    if (profile == null) {
      ref.read(pendingDeepLinkProvider.notifier).set(widget.sessionId);
      if (mounted) context.go(RouteNames.login);
      return;
    }

    // Resoudre la destination
    final target =
        await ref.read(deepLinkResolverProvider(widget.sessionId).future);
    if (mounted) context.go(target);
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
