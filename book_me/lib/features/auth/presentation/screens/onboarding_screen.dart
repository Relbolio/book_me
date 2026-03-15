/// Ecran #2 — Onboarding (4 slides, PageView horizontal).
/// Slide 0: Créez vos sessions
/// Slide 1: Partagez en un clic
/// Slide 2: Recevez des réservations
/// Slide 3: Soyez payé facilement
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/buttons/bm_ghost_button.dart';
import '../../../../shared/widgets/buttons/bm_primary_button.dart';
import '../../../../shared/widgets/layout/bm_page_dots.dart';
import '../../providers/onboarding_provider.dart';
import '../widgets/onboarding_slide.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _skip() async {
    debugPrint('[Onboarding] _skip() called');
    try {
      await markOnboardingCompleted(ref);
      debugPrint('[Onboarding] markOnboardingCompleted done, mounted=$mounted');
      if (mounted) {
        debugPrint('[Onboarding] → context.go(${RouteNames.login})');
        context.go(RouteNames.login);
        debugPrint('[Onboarding] context.go() executed');
      }
    } catch (e, st) {
      debugPrint('[Onboarding] _skip ERROR: $e\n$st');
    }
  }

  Future<void> _start() async {
    debugPrint('[Onboarding] _start() called');
    try {
      await markOnboardingCompleted(ref);
      debugPrint('[Onboarding] markOnboardingCompleted done, mounted=$mounted');
      if (mounted) {
        debugPrint('[Onboarding] → context.go(${RouteNames.register})');
        context.go(RouteNames.register);
        debugPrint('[Onboarding] context.go() executed');
      }
    } catch (e, st) {
      debugPrint('[Onboarding] _start ERROR: $e\n$st');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = context.l10n;

    final slides = [
      OnboardingSlide(
        imagePath: 'assets/images/onboarding_1_sessions.png',
        title: l10n.onboardingCreateSessions,
        description: l10n.onboardingCreateSessionsDesc,
      ),
      OnboardingSlide(
        imagePath: 'assets/images/onboarding_2_share.png',
        title: l10n.onboardingShareOneClick,
        description: l10n.onboardingShareOneClickDesc,
      ),
      OnboardingSlide(
        imagePath: 'assets/images/onboarding_3_bookings.png',
        title: l10n.onboardingReceiveBookings,
        description: l10n.onboardingReceiveBookingsDesc,
      ),
      OnboardingSlide(
        imagePath: 'assets/images/onboarding_4_payment.png',
        title: l10n.onboardingGetPaid,
        description: l10n.onboardingGetPaidDesc,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Stack(
          children: [
            // ── Slides ──────────────────────────────────────
            PageView(
              controller: _controller,
              onPageChanged: (page) => setState(() => _currentPage = page),
              children: slides,
            ),

            // ── Bouton "Passer" (haut droit, toutes les pages) ──
            Positioned(
              top: AppDimensions.gap16,
              right: AppDimensions.gap16,
              child: BmGhostButton(
                label: l10n.skip,
                onPressed: _skip,
                isSmall: true,
              ),
            ),

            // ── Dots + CTA (bas de l'écran) ──────────────────
            Positioned(
              left: AppDimensions.screenPadding,
              right: AppDimensions.screenPadding,
              bottom: AppDimensions.gap24,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BmPageDots(total: slides.length, current: _currentPage),
                  if (_currentPage == slides.length - 1) ...[
                    const SizedBox(height: AppDimensions.gap24),
                    BmPrimaryButton(
                      label: l10n.start,
                      onPressed: _start,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
