import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/Datamodel/enums/user_role.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/providers/onboarding_provider.dart';
import '../../core/providers/pending_deep_link_provider.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/role_selection_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/email_verification_screen.dart';
import '../../features/creator/presentation/screens/creator_home_screen.dart';
import '../../features/creator/presentation/screens/creator_profile_screen.dart';
import '../../features/creator/presentation/screens/session_create/session_create_screen.dart';
import '../../features/creator/presentation/screens/session_published_screen.dart';
import '../../features/creator/presentation/screens/session_detail_screen.dart';
import '../../features/creator/presentation/screens/deep_link_resolver_screen.dart';
import '../../features/creator/presentation/screens/role_upgrade_screen.dart';
import '../../features/creator/presentation/screens/sessions_list_screen.dart';
import '../../features/creator/presentation/screens/reservations_list_screen.dart';
import '../../features/creator/presentation/screens/reservation_detail_screen.dart';
import '../../features/creator/presentation/screens/dashboard_screen.dart';
import '../../features/creator/presentation/screens/payout_screen.dart';
import '../../features/booker/presentation/screens/booker_home_screen.dart';
import '../../features/booker/presentation/screens/search_results_screen.dart';
import '../../features/booker/presentation/screens/session_page_screen.dart';
import '../../features/booker/presentation/screens/booking/select_service_screen.dart';
import '../../features/booker/presentation/screens/booking/booking_form_screen.dart';
import '../../features/booker/presentation/screens/booking/payment_screen.dart';
import '../../features/booker/presentation/screens/booking/confirmation_screen.dart';
import '../../features/booker/presentation/screens/my_reservations_screen.dart';
import '../../features/booker/presentation/screens/favorites_screen.dart';
import '../../features/booker/presentation/screens/review_screen.dart';
import '../../features/booker/presentation/screens/booker_profile_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import 'route_names.dart';

/// Pont entre Riverpod et le refreshListenable de GoRouter
/// Inclut aussi le timer du splash screen
class _RouterNotifier extends ChangeNotifier {
  bool splashReady = false;

  _RouterNotifier(Ref ref) {
    ref.listen(authStateProvider, (prev, next) {
      debugPrint('[RouterNotifier] authState: $prev → $next');
      notifyListeners();
    });
    ref.listen(currentUserProfileProvider, (prev, next) {
      debugPrint('[RouterNotifier] userProfile changed');
      notifyListeners();
    });

    // Timer splash — apres 2.5s, notifie GoRouter pour rediriger
    Timer(const Duration(milliseconds: 2500), () {
      debugPrint('[RouterNotifier] Splash timer fired!');
      splashReady = true;
      notifyListeners();
    });
  }
}

/// Determine la destination en fonction du profil utilisateur
/// Priorite : emailVerified → roleSelected → onboardingCompleted → home par role
String _profileBasedTarget(
  UserRole role, {
  required bool emailVerified,
  required bool roleSelected,
  required bool onboardingCompleted,
}) {
  if (!emailVerified) return RouteNames.emailVerification;
  if (!roleSelected) return RouteNames.roleSelection;
  return switch (role) {
    UserRole.creator || UserRole.dual => onboardingCompleted
        ? RouteNames.creatorHome
        : RouteNames.creatorProfile,
    UserRole.booker => RouteNames.bookerHome,
  };
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final notifier = _RouterNotifier(ref);

  return GoRouter(
    initialLocation: RouteNames.splash,
    refreshListenable: notifier,
    redirect: (context, state) {
      final location = state.matchedLocation;
      final isSplash = location == RouteNames.splash;

      // Tant que le splash n'est pas pret, rester dessus
      if (isSplash) {
        if (!notifier.splashReady) {
          debugPrint('[Router] splash not ready yet');
          return null;
        }

        // Splash termine — determiner la destination
        debugPrint('[Router] splash ready, computing target...');

        // Verifier auth
        try {
          final authState = ref.read(authStateProvider);
          if (authState.value != null) {
            final profile = ref.read(currentUserProfileProvider).value;
            if (profile == null) {
              debugPrint('[Router] → splash (profile not loaded yet)');
              return null;
            }
            final target = _profileBasedTarget(
              profile.role,
              emailVerified: profile.emailVerified,
              roleSelected: profile.roleSelected,
              onboardingCompleted: profile.onboardingCompleted,
            );
            debugPrint('[Router] → $target (logged in)');
            return target;
          }
        } catch (e) {
          debugPrint('[Router] auth check error: $e');
        }

        // Verifier onboarding (lecture synchrone)
        try {
          final onboarding = ref.read(onboardingCompletedProvider);
          final done = onboarding.value ?? false;
          debugPrint('[Router] onboardingCompleted=$done');
          if (done) {
            debugPrint('[Router] → login');
            return RouteNames.login;
          }
        } catch (e) {
          debugPrint('[Router] onboarding check error: $e');
        }

        debugPrint('[Router] → onboarding');
        return RouteNames.onboarding;
      }

      debugPrint('[Router] redirect called for location=$location');
      final authState = ref.read(authStateProvider);
      final isLoggedIn = authState.value != null;
      final isAuthRoute = location.startsWith('/auth');
      debugPrint('[Router] isLoggedIn=$isLoggedIn, isAuthRoute=$isAuthRoute, authState=$authState');

      // Les routes deep link gerent elles-memes l'auth (DeepLinkResolverScreen)
      final isDeepLinkRoute = location.startsWith(RouteNames.deepLink) ||
          location.startsWith('/book_me/s');
      if (!isLoggedIn && !isAuthRoute && !isDeepLinkRoute) {
        debugPrint('[Router] → redirect to login (not logged in, not auth route)');
        return RouteNames.login;
      }
      // Certains ecrans auth sont accessibles apres connexion (email non verifie, selection role)
      final isPostSignUpRoute = location == RouteNames.emailVerification ||
          location == RouteNames.roleSelection ||
          location == RouteNames.creatorProfile;
      if (isLoggedIn && isAuthRoute && !isPostSignUpRoute) {
        final profile = ref.read(currentUserProfileProvider).value;
        if (profile == null) {
          debugPrint('[Router] → waiting for profile to load...');
          return null; // Attendre que le profil Firestore soit charge
        }
        // Verifier si un deep link est en attente (post-login)
        final pendingDeepLink = ref.read(pendingDeepLinkProvider);
        if (pendingDeepLink != null) {
          ref.read(pendingDeepLinkProvider.notifier).clear();
          debugPrint('[Router] → resuming deep link: $pendingDeepLink');
          return '${RouteNames.deepLink}/$pendingDeepLink';
        }
        final target = _profileBasedTarget(
          profile.role,
          emailVerified: profile.emailVerified,
          roleSelected: profile.roleSelected,
          onboardingCompleted: profile.onboardingCompleted,
        );
        debugPrint('[Router] → redirect to $target (logged in on auth route)');
        return target;
      }
      debugPrint('[Router] → no redirect, showing $location');
      return null;
    },
    routes: [
      // ── Auth ──
      GoRoute(
        path: RouteNames.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RouteNames.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.register,
        builder: (_, __) => const RegisterScreen(),
      ),
      GoRoute(
        path: RouteNames.roleSelection,
        builder: (_, __) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: RouteNames.forgotPassword,
        builder: (_, __) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: RouteNames.emailVerification,
        builder: (_, __) => const EmailVerificationScreen(),
      ),

      // ── Creator ──
      GoRoute(
        path: RouteNames.creatorHome,
        builder: (_, __) => const CreatorHomeScreen(),
      ),
      GoRoute(
        path: RouteNames.creatorProfile,
        builder: (_, __) => const CreatorProfileScreen(),
      ),
      GoRoute(
        path: RouteNames.sessionsList,
        builder: (_, __) => const SessionsListScreen(),
      ),
      GoRoute(
        path: RouteNames.sessionCreate,
        builder: (_, __) => const SessionCreateScreen(),
      ),
      GoRoute(
        path: RouteNames.sessionPublished,
        builder: (_, state) {
          final extra =
              (state.extra as Map?)?.cast<String, String>() ?? {};
          return SessionPublishedScreen(
            sessionId: extra['id'] ?? '',
            sessionUrl: extra['url'] ?? '',
          );
        },
      ),
      GoRoute(
        path: '${RouteNames.sessionDetail}/:id',
        builder: (_, state) => SessionDetailScreen(
          sessionId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: RouteNames.reservationsList,
        builder: (_, __) => const ReservationsListScreen(),
      ),
      GoRoute(
        path: '${RouteNames.reservationDetail}/:id',
        builder: (_, state) => ReservationDetailScreen(
          reservationId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: RouteNames.dashboard,
        builder: (_, __) => const DashboardScreen(),
      ),
      GoRoute(
        path: RouteNames.payout,
        builder: (_, __) => const PayoutScreen(),
      ),

      // ── Booker ──
      GoRoute(
        path: RouteNames.bookerHome,
        builder: (_, __) => const BookerHomeScreen(),
      ),
      GoRoute(
        path: RouteNames.searchResults,
        builder: (_, __) => const SearchResultsScreen(),
      ),
      GoRoute(
        path: '${RouteNames.sessionPage}/:id',
        builder: (_, state) => SessionPageScreen(
          sessionId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '${RouteNames.selectService}/:sessionId',
        builder: (_, state) => SelectServiceScreen(
          sessionId: state.pathParameters['sessionId']!,
        ),
      ),
      GoRoute(
        path: RouteNames.bookingForm,
        builder: (_, __) => const BookingFormScreen(),
      ),
      GoRoute(
        path: RouteNames.payment,
        builder: (_, __) => const PaymentScreen(),
      ),
      GoRoute(
        path: '${RouteNames.confirmation}/:reservationId',
        builder: (_, state) => ConfirmationScreen(
          reservationId: state.pathParameters['reservationId']!,
        ),
      ),
      GoRoute(
        path: RouteNames.myReservations,
        builder: (_, __) => const MyReservationsScreen(),
      ),
      GoRoute(
        path: RouteNames.favorites,
        builder: (_, __) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '${RouteNames.review}/:reservationId',
        builder: (_, state) => ReviewScreen(
          reservationId: state.pathParameters['reservationId']!,
        ),
      ),
      GoRoute(
        path: RouteNames.bookerProfile,
        builder: (_, __) => const BookerProfileScreen(),
      ),

      // ── Notifications ──
      GoRoute(
        path: RouteNames.notifications,
        builder: (_, __) => const NotificationsScreen(),
      ),

      // ── Deep Linking ──
      GoRoute(
        path: '${RouteNames.deepLink}/:sessionId',
        builder: (_, state) => DeepLinkResolverScreen(
          sessionId: state.pathParameters['sessionId']!,
        ),
      ),
      // GitHub Pages : /book_me/s/{sessionId}
      GoRoute(
        path: '/book_me/s/:sessionId',
        builder: (_, state) => DeepLinkResolverScreen(
          sessionId: state.pathParameters['sessionId']!,
        ),
      ),
      GoRoute(
        path: '${RouteNames.roleUpgrade}/:sessionId',
        builder: (_, state) => RoleUpgradeScreen(
          sessionId: state.pathParameters['sessionId']!,
        ),
      ),
    ],
  );
});
