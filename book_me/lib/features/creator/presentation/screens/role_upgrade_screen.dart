import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../core/providers/shared_providers.dart';
import '../../../../data/Datamodel/enums/user_role.dart';
import '../../../auth/providers/auth_provider.dart';
import '../../providers/creator_sessions_provider.dart';

/// Ecran d'upgrade de role pour un createur non-owner
/// qui ouvre un deep link vers la session d'un autre createur.
class RoleUpgradeScreen extends ConsumerWidget {
  const RoleUpgradeScreen({super.key, required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppColors.of(context);
    final sessionAsync = ref.watch(sessionDetailProvider(sessionId));
    final sessionName = sessionAsync.value?.name ?? '...';

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.screenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.swap_horiz_rounded,
                size: 64,
                color: AppColors.blue,
              ),
              const SizedBox(height: AppDimensions.gap24),
              Text(
                sessionName,
                style: AppTextStyles.h2(context),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.gap12),
              Text(
                context.l10n.switchToBookerDesc,
                style: AppTextStyles.bodySm(context),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.gap24),
              _UpgradeButton(sessionId: sessionId),
              const SizedBox(height: AppDimensions.gap12),
              TextButton(
                onPressed: () => context.go(RouteNames.creatorHome),
                child: Text(
                  context.l10n.back,
                  style: AppTextStyles.bodySm(context)
                      .copyWith(color: colors.textTertiary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UpgradeButton extends ConsumerStatefulWidget {
  const _UpgradeButton({required this.sessionId});
  final String sessionId;

  @override
  ConsumerState<_UpgradeButton> createState() => _UpgradeButtonState();
}

class _UpgradeButtonState extends ConsumerState<_UpgradeButton> {
  bool _loading = false;

  Future<void> _upgrade() async {
    setState(() => _loading = true);
    try {
      final user = ref.read(currentFirebaseUserProvider);
      if (user == null) return;
      await ref.read(userFirestoreServiceProvider).update(user.uid, {
        'role': UserRole.dual.value,
        'updatedAt': DateTime.now().toIso8601String(),
      });
      if (!mounted) return;
      context.showSnackBar(context.l10n.roleUpgradeSuccess);
      context.go('${RouteNames.sessionPage}/${widget.sessionId}');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: ElevatedButton(
        onPressed: _loading ? null : _upgrade,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.blue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
          ),
        ),
        child: _loading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(context.l10n.switchToBookerMode),
      ),
    );
  }
}
