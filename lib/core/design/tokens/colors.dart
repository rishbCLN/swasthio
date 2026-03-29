import 'package:flutter/material.dart';

/// Swasthio Color Tokens — "Orbital Dark" palette.
///
/// All colors are designed for dark-mode-first usage.
/// Reference layers by semantic name, never by raw hex in feature code.
abstract final class SwasthioColors {
  SwasthioColors._();

  // ── Surface Layers (elevation model) ───────────────────────────────────────
  /// Void — deepest background (#080A0F)
  static const surfaceBase = Color(0xFF080A0F);

  /// Cards, sheets resting on base (#0D1017)
  static const surface01 = Color(0xFF0D1017);

  /// Elevated cards, modals (#131820)
  static const surface02 = Color(0xFF131820);

  /// Overlays, popovers (#1A2130)
  static const surface03 = Color(0xFF1A2130);

  /// Hover / active states (#1F2A3C)
  static const surfaceHighlight = Color(0xFF1F2A3C);

  /// Glass surface — use with BackdropFilter
  static const surfaceGlass = Color(0xB8131820); // 72% opacity

  // ── Text Hierarchy ─────────────────────────────────────────────────────────
  /// Primary content (#F0F4FF)
  static const textPrimary = Color(0xFFF0F4FF);

  /// Supporting text (#8A9AB5)
  static const textSecondary = Color(0xFF8A9AB5);

  /// Placeholder, disabled (#4A5568)
  static const textTertiary = Color(0xFF4A5568);

  /// Text on light surfaces (#080A0F)
  static const textInverse = Color(0xFF080A0F);

  /// Interactive text, links (#4FC3F7)
  static const textAccent = Color(0xFF4FC3F7);

  // ── Accent System — "Bioluminescent" ───────────────────────────────────────
  /// Azure — primary interactive, trust, clarity (#4FC3F7)
  static const accentPrimary = Color(0xFF4FC3F7);

  /// Azure dim — pressed/subtle state (#1C4F6E)
  static const accentPrimaryDim = Color(0xFF1C4F6E);

  /// Azure glow — ambient for primary elements
  static const accentGlow = Color(0x264FC3F7); // 15% opacity

  /// Teal-green — health positive, vitals normal (#00E5A0)
  static const accentVital = Color(0xFF00E5A0);

  /// Teal dim (#004D35)
  static const accentVitalDim = Color(0xFF004D35);

  /// Warm amber — caution, labs, pending (#FFB547)
  static const accentAmber = Color(0xFFFFB547);

  /// Amber dim (#5C3A00)
  static const accentAmberDim = Color(0xFF5C3A00);

  /// Crimson — critical alerts, emergency, errors (#FF4D6A)
  static const accentCrimson = Color(0xFFFF4D6A);

  /// Crimson dim (#6B0020)
  static const accentCrimsonDim = Color(0xFF6B0020);

  /// Violet — wellness, community, mental health (#A78BFA)
  static const accentViolet = Color(0xFFA78BFA);

  /// Violet dim (#3D2980)
  static const accentVioletDim = Color(0xFF3D2980);

  // ── Semantic Feedback ──────────────────────────────────────────────────────
  static const statusSuccess = accentVital;
  static const statusWarning = accentAmber;
  static const statusError = accentCrimson;
  static const statusInfo = accentPrimary;
  static const statusNeutral = Color(0xFF8A9AB5);

  // ── Gradient Stop Helpers ──────────────────────────────────────────────────
  static const gradientHubStart = Color(0xFF0D1A2E);
  static const gradientHubEnd = surfaceBase;
  static const gradientEmergencyStart = Color(0xFF3D0010);
  static const gradientEmergencyEnd = surfaceBase;

  // ── Glow Colors (for BoxShadow) ────────────────────────────────────────────
  static const glowAzure = Color(0x404FC3F7); // 25%
  static const glowVital = Color(0x3300E5A0); // 20%
  static const glowAlert = Color(0x4DFF4D6A); // 30%
  static const glowAmber = Color(0x33FFB547); // 20%
  static const glowViolet = Color(0x33A78BFA); // 20%

  // ── Border / Divider ───────────────────────────────────────────────────────
  static const borderDefault = Color(0xFF1F2A3C);
  static const borderSubtle = Color(0xFF131820);
  static const borderAccent = Color(0xFF1C4F6E);
}
