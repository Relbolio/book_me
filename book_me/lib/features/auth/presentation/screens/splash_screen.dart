import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../config/routes/route_names.dart';
import '../../providers/auth_provider.dart';
import '../../providers/onboarding_provider.dart';

/// Ecran #1 — Splash Screen
/// Affiche le logo BookMe pendant 2,5 secondes, puis redirige
/// vers onboarding (premier lancement), login ou home (déjà connecté).
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2500), _navigate);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _navigate() async {
    if (!mounted) return;

    try {
      final authState = ref.read(authStateProvider);
      if (authState.value != null) {
        context.go(RouteNames.creatorHome);
        return;
      }
    } catch (_) {
      // Firebase pas configure — on continue vers onboarding/login
    }

    try {
      final onboardingCompleted =
          await ref.read(onboardingCompletedProvider.future);
      if (!mounted) return;

      if (onboardingCompleted) {
        context.go(RouteNames.login);
      } else {
        context.go(RouteNames.onboarding);
      }
    } catch (_) {
      if (!mounted) return;
      context.go(RouteNames.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.screenPadding,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/logo_bookme.png',
                width: 200,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.blue,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
