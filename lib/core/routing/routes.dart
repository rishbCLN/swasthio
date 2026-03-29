/// All named route paths for Swasthio.
/// Use these constants everywhere — never hardcode path strings.
abstract final class SwasthioRoutes {
  SwasthioRoutes._();

  // ── Splash (init holding screen) ───────────────────────────────────────────
  static const splash = '/splash';

  // ── Onboarding ─────────────────────────────────────────────────────────────
  static const welcome = '/';
  static const intentSelection = '/onboarding/intent';
  static const phoneVerification = '/onboarding/phone';
  static const biometricSetup = '/onboarding/biometric';
  static const consent = '/onboarding/consent';
  static const healthProfile = '/onboarding/profile';
  static const networkInvite = '/onboarding/network';
  static const onboardingComplete = '/onboarding/complete';

  // ── Main App ───────────────────────────────────────────────────────────────
  static const hub = '/hub';
  static const timeline = '/timeline';
  static const medications = '/medications';
  static const vault = '/vault';
  static const settings = '/settings';

  // ── Care Team ──────────────────────────────────────────────────────────────
  static const careTeam = '/care/team';
  static const messaging = '/care/messages';

  // ── Labs ───────────────────────────────────────────────────────────────────
  static const labs = '/labs';
  static const labResult = '/labs/:id/result';

  // ── Appointments ──────────────────────────────────────────────────────────
  static const appointments = '/appointments';
  static const appointmentBook = '/appointments/book';

  // ── Emergency ─────────────────────────────────────────────────────────────
  static const emergencyCard = '/emergency/card';
  static const sos = '/emergency/sos';

  // ── Insurance ─────────────────────────────────────────────────────────────
  static const insurance = '/insurance';

  // ── Community ─────────────────────────────────────────────────────────────
  static const community = '/community';
}
