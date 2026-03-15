import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Etat du formulaire de connexion
class LoginFormState {
  final String email;
  final String password;
  final bool obscurePassword;
  final bool isSubmitting;

  const LoginFormState({
    this.email = '',
    this.password = '',
    this.obscurePassword = true,
    this.isSubmitting = false,
  });

  LoginFormState copyWith({
    String? email,
    String? password,
    bool? obscurePassword,
    bool? isSubmitting,
  }) {
    return LoginFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

class LoginFormNotifier extends Notifier<LoginFormState> {
  @override
  LoginFormState build() => const LoginFormState();

  void setEmail(String v) => state = state.copyWith(email: v);
  void setPassword(String v) => state = state.copyWith(password: v);
  void toggleObscurePassword() =>
      state = state.copyWith(obscurePassword: !state.obscurePassword);
  void setSubmitting(bool v) => state = state.copyWith(isSubmitting: v);
  void reset() => state = const LoginFormState();
}

final loginFormProvider =
    NotifierProvider<LoginFormNotifier, LoginFormState>(
  LoginFormNotifier.new,
);
