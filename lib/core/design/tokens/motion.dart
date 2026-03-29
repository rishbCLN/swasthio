import 'package:flutter/animation.dart';

/// Swasthio Motion System — "Orbital Physics"
///
/// Motion derives from three principles:
/// - Mass: larger elements move slower
/// - Gravity: elements settle, not snap
/// - Orbital momentum: continuous low-amplitude motion for living elements
abstract final class SwasthioMotion {
  SwasthioMotion._();

  // ── Durations ──────────────────────────────────────────────────────────────
  static const Duration dMicro = Duration(milliseconds: 100);
  static const Duration dFast = Duration(milliseconds: 200);
  static const Duration dStandard = Duration(milliseconds: 300);
  static const Duration dDeliberate = Duration(milliseconds: 450);
  static const Duration dSlow = Duration(milliseconds: 650);
  static const Duration dScene = Duration(milliseconds: 900);
  static const Duration dSceneLong = Duration(milliseconds: 1400);

  // ── Easing Curves ──────────────────────────────────────────────────────────

  /// Standard — most UI transitions
  static const Curve easeStandard = Cubic(0.2, 0.0, 0.0, 1.0);

  /// Decelerate — elements entering the screen
  static const Curve easeDecelerate = Cubic(0.0, 0.0, 0.2, 1.0);

  /// Accelerate — elements leaving the screen
  static const Curve easeAccelerate = Cubic(0.3, 0.0, 1.0, 1.0);

  /// Emphasized — dramatic entries (large surfaces)
  static const Curve easeEmphasized = Cubic(0.05, 0.7, 0.1, 1.0);

  // ── Stagger Delays ─────────────────────────────────────────────────────────

  /// Per-item stagger for list animations
  static const Duration staggerList = Duration(milliseconds: 40);

  /// Per-node stagger for graph assembly
  static const Duration staggerNode = Duration(milliseconds: 80);

  /// Per-item stagger for card grids
  static const Duration staggerGrid = Duration(milliseconds: 60);

  /// Bottom sheet content stagger after sheet settles
  static const Duration staggerSheet = Duration(milliseconds: 30);

  // ── Ambient / Idle Animation Durations ────────────────────────────────────

  /// Patient node pulse period
  static const Duration ambientPulse = Duration(seconds: 3);

  /// Connection edge wave period
  static const Duration ambientEdge = Duration(seconds: 4);

  /// Alert node pulse period (faster = more urgent)
  static const Duration alertPulse = Duration(milliseconds: 1500);

  /// Slow icon rotation for active-data nodes
  static const Duration nodeRotation = Duration(seconds: 120); // 0.5 RPM

  // ── Spring Configurations (for use with SpringDescription) -────────────────

  /// Node tap expand
  static const ({double mass, double stiffness, double damping}) springNodeTap =
      (mass: 0.8, stiffness: 380, damping: 26);

  /// Bottom sheet open
  static const ({double mass, double stiffness, double damping}) springSheet =
      (mass: 1.0, stiffness: 320, damping: 30);

  /// Consent toggle
  static const ({double mass, double stiffness, double damping}) springConsent =
      (mass: 0.5, stiffness: 500, damping: 22);

  /// Alert appearance (slight bounce = urgency)
  static const ({double mass, double stiffness, double damping}) springAlert =
      (mass: 0.7, stiffness: 450, damping: 20);

  /// Graph settle (heavy, gravitational)
  static const ({double mass, double stiffness, double damping}) springGraph =
      (mass: 1.4, stiffness: 180, damping: 35);

  // ── Helper: stagger delay for index ────────────────────────────────────────
  static Duration listDelay(int index, {int maxStagger = 8}) {
    final capped = index.clamp(0, maxStagger - 1);
    return Duration(milliseconds: capped * staggerList.inMilliseconds);
  }

  static Duration nodeDelay(int index) {
    return Duration(milliseconds: index * staggerNode.inMilliseconds);
  }
}
