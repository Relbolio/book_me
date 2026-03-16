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
import '../../providers/login_form_provider.dart';
import '../widgets/auth_background_layout.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_social_section.dart';

/// Ecran de connexion — email/password + Google Sign-In.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    ref.read(loginFormProvider.notifier).setSubmitting(true);
    await ref.read(authControllerProvider.notifier).signInWithEmail(
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
    ref.read(loginFormProvider.notifier).setSubmitting(false);
    if (!mounted) return;
    final authState = ref.read(authControllerProvider);
    if (authState.hasError) {
      context.showSnackBar(authState.error.toString(), isError: true);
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
  //   final formState = ref.watch(loginFormProvider);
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
  //             AuthHeader(title: l10n.loginTitle, subtitle: l10n.loginSubtitle),
  //             const SizedBox(height: AppDimensions.sectionMarginTop),
  //             BmTextField(
  //               controller: _emailCtrl,
  //               label: l10n.email,
  //               keyboardType: TextInputType.emailAddress,
  //               onChanged: ref.read(loginFormProvider.notifier).setEmail,
  //               validator: (v) {
  //                 if (v == null || v.trim().isEmpty) return l10n.emailRequired;
  //                 if (!RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(v)) return l10n.emailRequired;
  //                 return null;
  //               },
  //             ),
  //             const SizedBox(height: AppDimensions.itemGap),
  //             BmTextField(
  //               controller: _passwordCtrl,
  //               label: l10n.password,
  //               obscureText: formState.obscurePassword,
  //               onChanged: ref.read(loginFormProvider.notifier).setPassword,
  //               validator: (v) => v == null || v.isEmpty ? l10n.passwordRequired : null,
  //               suffixIcon: IconButton(
  //                 icon: Icon(formState.obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined),
  //                 onPressed: ref.read(loginFormProvider.notifier).toggleObscurePassword,
  //               ),
  //             ),
  //             const SizedBox(height: AppDimensions.gap8),
  //             Align(
  //               alignment: Alignment.centerRight,
  //               child: GestureDetector(
  //                 onTap: () => context.go(RouteNames.forgotPassword),
  //                 child: Text(
  //                   l10n.forgotPasswordLink,
  //                   style: AppTextStyles.bodySm(context).copyWith(color: AppColors.blue),
  //                 ),
  //               ),
  //             ),
  //             const SizedBox(height: AppDimensions.cardGap),
  //             BmPrimaryButton(
  //               label: l10n.signIn,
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
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Text(l10n.noAccount, style: AppTextStyles.bodySm(context)),
  //                 const SizedBox(width: 4),
  //                 GestureDetector(
  //                   onTap: () => context.go(RouteNames.register),
  //                   child: Text(
  //                     l10n.signUpLink,
  //                     style: AppTextStyles.bodySm(context).copyWith(color: AppColors.blue),
  //                   ),
  //                 ),
  //               ],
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
    final formState = ref.watch(loginFormProvider);
    final l10n = context.l10n;

    return AuthBackgroundLayout(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AuthHeader(title: l10n.loginTitle, subtitle: l10n.loginSubtitle),
            const SizedBox(height: AppDimensions.sectionMarginTop),
            BmTextField(
              controller: _emailCtrl,
              label: l10n.email,
              keyboardType: TextInputType.emailAddress,
              onChanged: ref.read(loginFormProvider.notifier).setEmail,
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
              obscureText: formState.obscurePassword,
              onChanged: ref.read(loginFormProvider.notifier).setPassword,
              validator: (v) => v == null || v.isEmpty ? l10n.passwordRequired : null,
              suffixIcon: IconButton(
                icon: Icon(formState.obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                onPressed: ref.read(loginFormProvider.notifier).toggleObscurePassword,
              ),
            ),
            const SizedBox(height: AppDimensions.gap8),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => context.go(RouteNames.forgotPassword),
                child: Text(
                  l10n.forgotPasswordLink,
                  style: AppTextStyles.bodySm(context).copyWith(color: AppColors.blue),
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.cardGap),
            BmPrimaryButton(
              label: l10n.signIn,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.noAccount, style: AppTextStyles.bodySm(context)),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: () => context.go(RouteNames.register),
                  child: Text(
                    l10n.signUpLink,
                    style: AppTextStyles.bodySm(context).copyWith(color: AppColors.blue),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
