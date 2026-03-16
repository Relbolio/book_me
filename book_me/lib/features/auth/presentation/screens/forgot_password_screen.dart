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
import '../widgets/auth_header.dart';

/// Ecran de récupération de mot de passe — email → lien de réinitialisation.
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  bool _submitted = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    await ref.read(authControllerProvider.notifier).resetPassword(_emailCtrl.text.trim());
    if (!mounted) return;
    setState(() => _isLoading = false);
    final authState = ref.read(authControllerProvider);
    if (authState.hasError) {
      context.showSnackBar(authState.error.toString(), isError: true);
    } else {
      setState(() => _submitted = true);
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
  //       child: _submitted
  //           ? _buildSuccessState(context, l10n, colors)
  //           : _buildFormState(context, l10n, colors),
  //     ),
  //   );
  // }
  //
  // Widget _buildFormState(BuildContext context, dynamic l10n, AppColorsScheme colors) {
  //   return Form(
  //     key: _formKey,
  //     child: ListView(
  //       padding: const EdgeInsets.symmetric(
  //         horizontal: AppDimensions.screenPadding,
  //         vertical: AppDimensions.sectionMarginTop,
  //       ),
  //       children: [
  //         GestureDetector(
  //           onTap: () => context.canPop() ? context.pop() : context.go(RouteNames.login),
  //           child: Icon(Icons.arrow_back, color: colors.textPrimary),
  //         ),
  //         const SizedBox(height: AppDimensions.sectionMarginTop),
  //         AuthHeader(title: l10n.forgotPasswordTitle, subtitle: l10n.forgotPasswordSubtitle),
  //         const SizedBox(height: AppDimensions.sectionMarginTop),
  //         BmTextField(
  //           controller: _emailCtrl,
  //           label: l10n.email,
  //           keyboardType: TextInputType.emailAddress,
  //           validator: (v) {
  //             if (v == null || v.trim().isEmpty) return l10n.emailRequired;
  //             if (!RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(v)) return l10n.emailRequired;
  //             return null;
  //           },
  //         ),
  //         const SizedBox(height: AppDimensions.cardGap),
  //         BmPrimaryButton(
  //           label: l10n.sendResetLink,
  //           isLoading: _isLoading,
  //           onPressed: _isLoading ? null : _submit,
  //         ),
  //       ],
  //     ),
  //   );
  // }
  //
  // Widget _buildSuccessState(BuildContext context, dynamic l10n, AppColorsScheme colors) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding),
  //     child: Column(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         const BmSuccessCircle(),
  //         const SizedBox(height: AppDimensions.sectionMarginTop),
  //         Text(l10n.resetLinkSent, style: AppTextStyles.h2(context), textAlign: TextAlign.center),
  //         const SizedBox(height: AppDimensions.gap8),
  //         Text(l10n.resetLinkSentDesc, style: AppTextStyles.bodySm(context), textAlign: TextAlign.center),
  //         const SizedBox(height: AppDimensions.sectionMarginTop),
  //         BmGhostButton(
  //           label: l10n.backToLogin,
  //           width: double.infinity,
  //           onPressed: () => context.go(RouteNames.login),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  // === END PREVIOUS IMPLEMENTATION ===

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;

    return AuthBackgroundLayout(
      child: _submitted
          ? _buildSuccessContent(context, l10n)
          : _buildFormContent(context, l10n, colors),
    );
  }

  Widget _buildFormContent(BuildContext context, dynamic l10n, AppColorsScheme colors) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: () => context.canPop() ? context.pop() : context.go(RouteNames.login),
            child: Icon(Icons.arrow_back, color: colors.textPrimary),
          ),
          const SizedBox(height: AppDimensions.sectionMarginTop),
          AuthHeader(title: l10n.forgotPasswordTitle, subtitle: l10n.forgotPasswordSubtitle),
          const SizedBox(height: AppDimensions.sectionMarginTop),
          BmTextField(
            controller: _emailCtrl,
            label: l10n.email,
            keyboardType: TextInputType.emailAddress,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return l10n.emailRequired;
              if (!RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(v)) return l10n.emailRequired;
              return null;
            },
          ),
          const SizedBox(height: AppDimensions.cardGap),
          BmPrimaryButton(
            label: l10n.sendResetLink,
            isLoading: _isLoading,
            onPressed: _isLoading ? null : _submit,
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessContent(BuildContext context, dynamic l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(child: BmSuccessCircle()),
        const SizedBox(height: AppDimensions.sectionMarginTop),
        Text(l10n.resetLinkSent, style: AppTextStyles.h2(context), textAlign: TextAlign.center),
        const SizedBox(height: AppDimensions.gap8),
        Text(l10n.resetLinkSentDesc, style: AppTextStyles.bodySm(context), textAlign: TextAlign.center),
        const SizedBox(height: AppDimensions.sectionMarginTop),
        BmGhostButton(
          label: l10n.backToLogin,
          width: double.infinity,
          onPressed: () => context.go(RouteNames.login),
        ),
      ],
    );
  }
}
