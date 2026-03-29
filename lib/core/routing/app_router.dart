import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/presentation/screens/welcome_screen.dart';
import '../../features/onboarding/presentation/screens/intent_selection_screen.dart';
import '../../features/onboarding/presentation/screens/phone_verification_screen.dart';
import '../../features/onboarding/presentation/screens/biometric_setup_screen.dart';
import '../../features/onboarding/presentation/screens/consent_screen.dart';
import '../../features/onboarding/presentation/screens/health_profile_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_complete_screen.dart';
import '../../features/hub/presentation/screens/hub_screen.dart';
import '../../features/timeline/presentation/screens/timeline_screen.dart';
import '../../features/medications/presentation/screens/medication_schedule_screen.dart';
import '../../features/emergency/presentation/screens/emergency_card_screen.dart';
import '../../features/emergency/presentation/screens/sos_screen.dart';
import '../../features/vault/presentation/screens/vault_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../auth/auth_provider.dart';
import 'routes.dart';

// ── Router Notifier ───────────────────────────────────────────────────────────
//
// Bridges Riverpod auth state → GoRouter redirect, WITHOUT recreating the
// GoRouter instance. When auth state changes, notifyListeners() fires which
// causes GoRouter to re-run redirect() with the latest state.
//
// Key rule: never call ref.watch() inside a Provider body that returns a
// GoRouter — doing so rebuilds/replaces the router on every auth change,
// resetting navigation to initialLocation and causing the login loop.

class _RouterNotifier extends ChangeNotifier {
  _RouterNotifier(this._ref) {
    // Listen (not watch) so we get called on each auth state change without
    // re-creating this notifier or the router.
    _ref.listen<AuthState>(authStateProvider, (_, __) => notifyListeners());
  }

  final Ref _ref;

  String? redirect(BuildContext context, GoRouterState state) {
    final auth = _ref.read(authStateProvider);
    final loc = state.matchedLocation;

    final isSplash = loc == SwasthioRoutes.splash;

    // While auth is still initialising, funnel to splash — show nothing else.
    if (auth is AuthStateInitial || auth is AuthStateLoading) {
      return isSplash ? null : SwasthioRoutes.splash;
    }

    final isAuthenticated = auth is AuthStateAuthenticated;
    final isOnboarding = loc.startsWith('/onboarding');
    final isWelcome = loc == SwasthioRoutes.welcome;

    // Splash is a transient; once auth is known, always leave it.
    if (isSplash) {
      return isAuthenticated ? SwasthioRoutes.hub : SwasthioRoutes.welcome;
    }

    // Unauthenticated user on a protected route → welcome.
    if (!isAuthenticated && !isOnboarding && !isWelcome) {
      return SwasthioRoutes.welcome;
    }

    // Authenticated user on welcome / onboarding → hub.
    if (isAuthenticated && (isWelcome || isOnboarding)) {
      return SwasthioRoutes.hub;
    }

    return null;
  }
}

// ── App Router Provider ───────────────────────────────────────────────────────
//
// Created ONCE. The notifier drives redirects; the router itself never rebuilds.

final appRouterProvider = Provider<GoRouter>((ref) {
  final notifier = _RouterNotifier(ref);

  return GoRouter(
    initialLocation: SwasthioRoutes.splash,
    debugLogDiagnostics: false,
    refreshListenable: notifier,
    redirect: notifier.redirect,
    routes: [
      // ── Splash (init holding screen) ────────────────────────────────────────
      GoRoute(
        path: SwasthioRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // ── Onboarding ──────────────────────────────────────────────────────────
      GoRoute(
        path: SwasthioRoutes.welcome,
        name: 'welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: SwasthioRoutes.intentSelection,
        name: 'intent-selection',
        builder: (context, state) => const IntentSelectionScreen(),
      ),
      GoRoute(
        path: SwasthioRoutes.phoneVerification,
        name: 'phone-verification',
        builder: (context, state) => const PhoneVerificationScreen(),
      ),
      GoRoute(
        path: SwasthioRoutes.biometricSetup,
        name: 'biometric-setup',
        builder: (context, state) => const BiometricSetupScreen(),
      ),
      GoRoute(
        path: SwasthioRoutes.consent,
        name: 'consent',
        builder: (context, state) => const ConsentScreen(),
      ),
      GoRoute(
        path: SwasthioRoutes.healthProfile,
        name: 'health-profile',
        builder: (context, state) => const HealthProfileScreen(),
      ),
      GoRoute(
        path: SwasthioRoutes.onboardingComplete,
        name: 'onboarding-complete',
        builder: (context, state) => const OnboardingCompleteScreen(),
      ),

      // ── Main App Shell ───────────────────────────────────────────────────────
      ShellRoute(
        builder: (context, state, child) => _AppShell(child: child),
        routes: [
          GoRoute(
            path: SwasthioRoutes.hub,
            name: 'hub',
            builder: (context, state) => const HubScreen(),
          ),
          GoRoute(
            path: SwasthioRoutes.timeline,
            name: 'timeline',
            builder: (context, state) => const TimelineScreen(),
          ),
          GoRoute(
            path: SwasthioRoutes.medications,
            name: 'medications',
            builder: (context, state) => const MedicationScheduleScreen(),
          ),
          GoRoute(
            path: SwasthioRoutes.vault,
            name: 'vault',
            builder: (context, state) => const VaultScreen(),
          ),
          GoRoute(
            path: SwasthioRoutes.settings,
            name: 'settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),

      // ── Emergency (full-screen, outside shell) ───────────────────────────────
      GoRoute(
        path: SwasthioRoutes.emergencyCard,
        name: 'emergency-card',
        builder: (context, state) => const EmergencyCardScreen(),
      ),
      GoRoute(
        path: SwasthioRoutes.sos,
        name: 'sos',
        builder: (context, state) => const SosScreen(),
      ),
    ],
    errorBuilder: (context, state) => const Scaffold(
      backgroundColor: Color(0xFF080A0F),
      body: Center(
        child: Text('Screen not found', style: TextStyle(color: Colors.white70)),
      ),
    ),
  );
});

// ── App Shell ─────────────────────────────────────────────────────────────────

class _AppShell extends StatelessWidget {
  const _AppShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
