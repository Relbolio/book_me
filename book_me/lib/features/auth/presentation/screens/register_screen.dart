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
import '../../providers/register_form_provider.dart';
import '../widgets/auth_background_layout.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_social_section.dart';

/// Ecran d'inscription — email/password + Google Sign-In.
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final form = ref.read(registerFormProvider.notifier);
    form.setSubmitting(true);
    await ref.read(authControllerProvider.notifier).signUpWithEmail(
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
      firstName: _firstNameCtrl.text.trim(),
      lastName: _lastNameCtrl.text.trim(),
    );
    form.setSubmitting(false);
    if (!mounted) return;
    final authState = ref.read(authControllerProvider);
    if (authState.hasError) {
      context.showSnackBar(authState.error.toString(), isError: true);
    } else {
      await ref.read(authControllerProvider.notifier).sendEmailVerification();
      if (mounted) context.go(RouteNames.emailVerification);
    }
  }

  Future<void> _googleSignIn() async {
    await ref.read(authControllerProvider.notifier).signInWithGoogle();
    if (!mounted) return;
    final authState = ref.read(authControllerProvider);
    if (authState.hasError) {
      context.showSnackBar(authState.error.toString(), isError: true);
    }
  }

  // === PREVIOUS IMPLEMENTATION (flat layout) ===
  // @override
  // Widget build(BuildContext context) {
  //   final formState = ref.watch(registerFormProvider);
  //   final colors = AppColors.of(context);
  //   final l10n = context.l10n;
  //
  //   return Scaffold(
  //     backgroundColor: colors.background,
  //     body: SafeArea(
  //       child: Form(
  //         key: _formKey,
  //         child: ListView(
  //           padding: const EdgeInsets.symmetric(
  //             horizontal: AppDimensions.screenPadding,
  //             vertical: AppDimensions.sectionMarginTop,
  //           ),
  //           children: [
  //             AuthHeader(title: l10n.registerTitle, subtitle: l10n.registerSubtitle),
  //             const SizedBox(height: AppDimensions.sectionMarginTop),
  //             _buildFields(context, formState, l10n),
  //             const SizedBox(height: AppDimensions.cardGap),
  //             BmPrimaryButton(
  //               label: l10n.createAccount,
  //               isLoading: formState.isSubmitting,
  //               onPressed: formState.isSubmitting ? null : _submit,
  //             ),
  //             const SizedBox(height: AppDimensions.sectionMarginTop),
  //             AuthSocialSection(
  //               orLabel: l10n.orSeparator,
  //               googleLabel: l10n.continueWithGoogle,
  //               onGooglePressed: _googleSignIn,
  //             ),
  //             const SizedBox(height: AppDimensions.sectionMarginTop),
  //             _buildFooter(context, l10n),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }
  // === END PREVIOUS IMPLEMENTATION ===

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(registerFormProvider);
    final l10n = context.l10n;

    return AuthBackgroundLayout(
      sheetHeightFactor: 0.85,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuthHeader(title: l10n.registerTitle, subtitle: l10n.registerSubtitle),
            const SizedBox(height: AppDimensions.sectionMarginTop),
            _buildFields(context, formState, l10n),
            const SizedBox(height: AppDimensions.cardGap),
            BmPrimaryButton(
              label: l10n.createAccount,
              isLoading: formState.isSubmitting,
              onPressed: formState.isSubmitting ? null : _submit,
            ),
            const SizedBox(height: AppDimensions.sectionMarginTop),
            AuthSocialSection(
              orLabel: l10n.orSeparator,
              googleLabel: l10n.continueWithGoogle,
              onGooglePressed: _googleSignIn,
            ),
            const SizedBox(height: AppDimensions.sectionMarginTop),
            _buildFooter(context, l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildFields(BuildContext context, RegisterFormState s, dynamic l10n) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: BmTextField(
                controller: _firstNameCtrl,
                label: l10n.firstName,
                onChanged: ref.read(registerFormProvider.notifier).setFirstName,
                validator: (v) => v == null || v.trim().isEmpty ? l10n.firstNameRequired : null,
              ),
            ),
            const SizedBox(width: AppDimensions.itemGap),
            Expanded(
              child: BmTextField(
                controller: _lastNameCtrl,
                label: l10n.lastName,
                onChanged: ref.read(registerFormProvider.notifier).setLastName,
                validator: (v) => v == null || v.trim().isEmpty ? l10n.lastNameRequired : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.itemGap),
        BmTextField(
          controller: _emailCtrl,
          label: l10n.email,
          keyboardType: TextInputType.emailAddress,
          onChanged: ref.read(registerFormProvider.notifier).setEmail,
          validator: (v) {
            if (v == null || v.trim().isEmpty) return l10n.emailRequired;
            if (!RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(v)) return l10n.emailRequired;
            return null;
          },
        ),
        const SizedBox(height: AppDimensions.itemGap),
        BmTextField(
          controller: _passwordCtrl,
          label: l10n.password,
          hint: l10n.passwordHint,
          obscureText: s.obscurePassword,
          onChanged: ref.read(registerFormProvider.notifier).setPassword,
          validator: (v) {
            if (v == null || v.isEmpty) return l10n.passwordRequired;
            if (v.length < 8) return l10n.passwordTooShort;
            if (!RegExp(r'[A-Z]').hasMatch(v)) return l10n.passwordNoUppercase;
            if (!RegExp(r'[0-9]').hasMatch(v)) return l10n.passwordNoDigit;
            return null;
          },
          suffixIcon: IconButton(
            icon: Icon(s.obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined),
            onPressed: ref.read(registerFormProvider.notifier).toggleObscurePassword,
          ),
        ),
        const SizedBox(height: AppDimensions.gap6),
        BmPasswordStrengthBar(password: s.password),
        const SizedBox(height: AppDimensions.itemGap),
        BmTextField(
          controller: _confirmCtrl,
          label: l10n.confirmPassword,
          obscureText: s.obscureConfirm,
          onChanged: ref.read(registerFormProvider.notifier).setConfirmPassword,
          validator: (v) => v != _passwordCtrl.text ? l10n.passwordMismatch : null,
          suffixIcon: IconButton(
            icon: Icon(s.obscureConfirm ? Icons.visibility_outlined : Icons.visibility_off_outlined),
            onPressed: ref.read(registerFormProvider.notifier).toggleObscureConfirm,
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context, dynamic l10n) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(l10n.alreadyHaveAccount, style: AppTextStyles.bodySm(context)),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: () => context.go(RouteNames.login),
          child: Text(
            l10n.signInLink,
            style: AppTextStyles.bodySm(context).copyWith(color: AppColors.blue),
          ),
        ),
      ],
    );
  }
}
