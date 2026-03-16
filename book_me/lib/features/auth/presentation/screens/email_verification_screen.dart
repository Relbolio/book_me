import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../providers/auth_controller.dart';
import '../widgets/auth_background_layout.dart';

/// Ecran d'attente de vérification email — envoi / vérification du lien.
class EmailVerificationScreen extends ConsumerStatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  ConsumerState<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends ConsumerState<EmailVerificationScreen> {
  bool _isChecking = false;
  bool _isResending = false;

  Future<void> _onBack() async {
    await ref.read(authControllerProvider.notifier).signOut();
    if (!mounted) return;
    context.go(RouteNames.login);
  }

  Future<void> _checkVerified() async {
    setState(() => _isChecking = true);
    final verified = await ref.read(authControllerProvider.notifier).checkEmailVerified();
    if (!mounted) return;
    setState(() => _isChecking = false);
    if (verified) {
      context.showSnackBar(context.l10n.emailVerified);
      context.go(RouteNames.roleSelection);
    } else {
      context.showSnackBar(context.l10n.emailVerificationDesc, isError: true);
    }
  }

  Future<void> _resend() async {
    setState(() => _isResending = true);
    await ref.read(authControllerProvider.notifier).sendEmailVerification();
    if (!mounted) return;
    setState(() => _isResending = false);
    final authState = ref.read(authControllerProvider);
    if (authState.hasError) {
      context.showSnackBar(authState.error.toString(), isError: true);
    } else {
      context.showSnackBar(context.l10n.resendEmail);
    }
  }

  // === PREVIOUS IMPLEMENTATION (flat layout) ===
  // @override
  // Widget build(BuildContext context) {
  //   final colors = AppColors.of(context);
  //   final l10n = context.l10n;
  //
  //   return Scaffold(
  //     backgroundColor: colors.background,
  //     body: SafeArea(
  //       child: Padding(
  //         padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding),
  //         child: Column(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             _EmailCircle(),
  //             const SizedBox(height: AppDimensions.sectionMarginTop),
  //             Text(l10n.emailVerificationTitle, style: AppTextStyles.h2(context), textAlign: TextAlign.center),
  //             const SizedBox(height: AppDimensions.gap8),
  //             Text(
  //               l10n.emailVerificationDesc,
  //               style: AppTextStyles.bodySm(context),
  //               textAlign: TextAlign.center,
  //             ),
  //             const SizedBox(height: AppDimensions.sectionMarginTop),
  //             BmPrimaryButton(
  //               label: l10n.verifyEmail,
  //               isLoading: _isChecking,
  //               onPressed: _isChecking ? null : _checkVerified,
  //             ),
  //             const SizedBox(height: AppDimensions.cardGap),
  //             BmGhostButton(
  //               label: l10n.resendEmail,
  //               width: double.infinity,
  //               onPressed: _isResending ? null : _resend,
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }
  // === END PREVIOUS IMPLEMENTATION ===

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final isBusy = _isChecking || _isResending;

    return AuthBackgroundLayout(
      onBack: isBusy ? null : _onBack,
      backTooltip: l10n.backToLogin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: _EmailCircle()),
          const SizedBox(height: AppDimensions.sectionMarginTop),
          Text(
            l10n.emailVerificationTitle,
            style: AppTextStyles.h2(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.gap8),
          Text(
            l10n.emailVerificationDesc,
            style: AppTextStyles.bodySm(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.sectionMarginTop),
          BmPrimaryButton(
            label: l10n.verifyEmail,
            isLoading: _isChecking,
            onPressed: _isChecking ? null : _checkVerified,
          ),
          const SizedBox(height: AppDimensions.cardGap),
          BmGhostButton(
            label: l10n.resendEmail,
            width: double.infinity,
            onPressed: _isResending ? null : _resend,
          ),
        ],
      ),
    );
  }
}

/// Cercle de statut email — même style que BmSuccessCircle mais avec icône email.
class _EmailCircle extends StatelessWidget {
  const _EmailCircle();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    const size = AppDimensions.successCircleSize;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.blueDim,
        boxShadow: [
          BoxShadow(
            color: AppColors.blue.withValues(alpha: 0.25),
            blurRadius: 32,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.email_outlined,
          color: AppColors.blue,
          size: size * 0.45,
        ),
      ),
    );
  }
}
