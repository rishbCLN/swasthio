import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Swasthio Typography System — "Orbital Dark"
///
/// Primary:    Inter (variable, 300–800)
/// Display:    Sora (400–700) — geometric, distinctive
/// Monospace:  JetBrains Mono (400–500) — for values, IDs, codes
///
/// Fonts are served at runtime via google_fonts package.
abstract final class SwasthioTypography {
  SwasthioTypography._();

  // ── Display — Sora ─────────────────────────────────────────────────────────
  static final displayXl = GoogleFonts.sora(
    fontSize: 40,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.15,
  );

  static final displayLg = GoogleFonts.sora(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.2,
  );

  static final displayMd = GoogleFonts.sora(
    fontSize: 26,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    height: 1.25,
  );

  // ── Headings — Inter ───────────────────────────────────────────────────────
  static final headingLg = GoogleFonts.inter(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.3,
  );

  static final headingMd = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
    height: 1.35,
  );

  static final headingSm = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.4,
  );

  // ── Body — Inter ───────────────────────────────────────────────────────────
  static final bodyLg = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.1,
    height: 1.55,
  );

  static final bodyMd = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.1,
    height: 1.55,
  );

  static final bodySm = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.2,
    height: 1.5,
  );

  // ── Labels — Inter ─────────────────────────────────────────────────────────
  static final labelLg = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.4,
    height: 1.3,
  );

  static final labelSm = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.6,
    height: 1.3,
  );

  // ── Monospace — JetBrains Mono ─────────────────────────────────────────────
  static final monoMd = GoogleFonts.jetBrainsMono(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.5,
  );

  static final monoSm = GoogleFonts.jetBrainsMono(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.5,
  );
}
