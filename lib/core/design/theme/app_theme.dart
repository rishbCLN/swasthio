import 'package:flutter/material.dart';
import '../tokens/colors.dart';
import '../tokens/typography.dart';
import '../tokens/spacing.dart';

/// Swasthio ThemeData — dark-mode-first.
///
/// This is the single source of theme truth.
/// All screens must be wrapped in a widget tree that uses this theme.
abstract final class SwasthioTheme {
  SwasthioTheme._();

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);

    return base.copyWith(
      brightness: Brightness.dark,

      // ── Color Scheme ────────────────────────────────────────────────────────
      colorScheme: const ColorScheme.dark(
        brightness: Brightness.dark,
        background: SwasthioColors.surfaceBase,
        surface: SwasthioColors.surface01,
        surfaceContainerLow: SwasthioColors.surface01,
        surfaceContainer: SwasthioColors.surface02,
        surfaceContainerHigh: SwasthioColors.surface03,
        onBackground: SwasthioColors.textPrimary,
        onSurface: SwasthioColors.textPrimary,
        onSurfaceVariant: SwasthioColors.textSecondary,
        primary: SwasthioColors.accentPrimary,
        onPrimary: SwasthioColors.textInverse,
        primaryContainer: SwasthioColors.accentPrimaryDim,
        onPrimaryContainer: SwasthioColors.accentPrimary,
        secondary: SwasthioColors.accentVital,
        onSecondary: SwasthioColors.textInverse,
        secondaryContainer: SwasthioColors.accentVitalDim,
        error: SwasthioColors.accentCrimson,
        onError: SwasthioColors.textPrimary,
        errorContainer: SwasthioColors.accentCrimsonDim,
        outline: SwasthioColors.borderDefault,
        outlineVariant: SwasthioColors.borderSubtle,
        scrim: Color(0xCC080A0F),
      ),

      // ── Scaffold ────────────────────────────────────────────────────────────
      scaffoldBackgroundColor: SwasthioColors.surfaceBase,

      // ── AppBar ──────────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: SwasthioColors.surfaceBase,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: SwasthioTypography.headingMd.copyWith(
          color: SwasthioColors.textPrimary,
        ),
        iconTheme: const IconThemeData(
          color: SwasthioColors.textPrimary,
          size: 24,
        ),
      ),

      // ── Card ────────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: SwasthioColors.surface01,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SwasthioRadius.md),
          side: const BorderSide(
            color: SwasthioColors.borderSubtle,
            width: 1,
          ),
        ),
        margin: EdgeInsets.zero,
      ),

      // ── Elevated Button ─────────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: SwasthioColors.accentPrimary,
          foregroundColor: SwasthioColors.textInverse,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(
            horizontal: SwasthioSpacing.s6,
            vertical: SwasthioSpacing.s4,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SwasthioRadius.sm),
          ),
          elevation: 0,
          textStyle: SwasthioTypography.labelLg,
        ),
      ),

      // ── Outlined Button ─────────────────────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: SwasthioColors.accentPrimary,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(
            horizontal: SwasthioSpacing.s6,
            vertical: SwasthioSpacing.s4,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SwasthioRadius.sm),
          ),
          side: const BorderSide(color: SwasthioColors.borderAccent, width: 1),
          textStyle: SwasthioTypography.labelLg,
        ),
      ),

      // ── Text Button ─────────────────────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: SwasthioColors.accentPrimary,
          minimumSize: const Size(44, 44),
          textStyle: SwasthioTypography.labelLg,
        ),
      ),

      // ── Input / TextField ───────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: SwasthioColors.surface02,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: SwasthioSpacing.s4,
          vertical: SwasthioSpacing.s4,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SwasthioRadius.sm),
          borderSide: const BorderSide(
            color: SwasthioColors.borderDefault,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SwasthioRadius.sm),
          borderSide: const BorderSide(
            color: SwasthioColors.borderDefault,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SwasthioRadius.sm),
          borderSide: const BorderSide(
            color: SwasthioColors.accentPrimary,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SwasthioRadius.sm),
          borderSide: const BorderSide(
            color: SwasthioColors.accentCrimson,
            width: 1,
          ),
        ),
        hintStyle: SwasthioTypography.bodyMd.copyWith(
          color: SwasthioColors.textTertiary,
        ),
        labelStyle: SwasthioTypography.bodyMd.copyWith(
          color: SwasthioColors.textSecondary,
        ),
      ),

      // ── Divider ─────────────────────────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color: SwasthioColors.borderSubtle,
        thickness: 1,
        space: 1,
      ),

      // ── Bottom Sheet ────────────────────────────────────────────────────────
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: SwasthioColors.surface02,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(SwasthioRadius.xxl),
          ),
        ),
        dragHandleColor: SwasthioColors.textTertiary,
        showDragHandle: true,
      ),

      // ── Chip ────────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: SwasthioColors.surface02,
        selectedColor: SwasthioColors.accentPrimaryDim,
        labelStyle: SwasthioTypography.labelSm.copyWith(
          color: SwasthioColors.textSecondary,
        ),
        side: const BorderSide(color: SwasthioColors.borderDefault, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SwasthioRadius.xs),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: SwasthioSpacing.s2,
          vertical: SwasthioSpacing.s1,
        ),
      ),

      // ── Progress Indicator ──────────────────────────────────────────────────
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: SwasthioColors.accentPrimary,
        linearTrackColor: SwasthioColors.surface02,
        circularTrackColor: SwasthioColors.surface02,
      ),

      // ── Switch ──────────────────────────────────────────────────────────────
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return SwasthioColors.accentPrimary;
          }
          return SwasthioColors.textTertiary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return SwasthioColors.accentPrimaryDim;
          }
          return SwasthioColors.surface03;
        }),
        trackOutlineColor:
            const WidgetStatePropertyAll(Colors.transparent),
      ),

      // ── Text Theme ──────────────────────────────────────────────────────────
      textTheme: TextTheme(
        displayLarge: SwasthioTypography.displayXl
            .copyWith(color: SwasthioColors.textPrimary),
        displayMedium: SwasthioTypography.displayLg
            .copyWith(color: SwasthioColors.textPrimary),
        displaySmall: SwasthioTypography.displayMd
            .copyWith(color: SwasthioColors.textPrimary),
        headlineLarge: SwasthioTypography.headingLg
            .copyWith(color: SwasthioColors.textPrimary),
        headlineMedium: SwasthioTypography.headingMd
            .copyWith(color: SwasthioColors.textPrimary),
        headlineSmall: SwasthioTypography.headingSm
            .copyWith(color: SwasthioColors.textPrimary),
        bodyLarge: SwasthioTypography.bodyLg
            .copyWith(color: SwasthioColors.textPrimary),
        bodyMedium: SwasthioTypography.bodyMd
            .copyWith(color: SwasthioColors.textSecondary),
        bodySmall: SwasthioTypography.bodySm
            .copyWith(color: SwasthioColors.textTertiary),
        labelLarge: SwasthioTypography.labelLg
            .copyWith(color: SwasthioColors.textPrimary),
        labelSmall: SwasthioTypography.labelSm
            .copyWith(color: SwasthioColors.textSecondary),
      ),

      // ── Page Transitions ────────────────────────────────────────────────────
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}

// Re-export radius for convenience
abstract final class SwasthioRadius {
  SwasthioRadius._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double full = 9999;
}
