import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/design/tokens/colors.dart';
import '../../core/design/tokens/typography.dart';

/// Minimal holding screen shown while auth state is being read from storage.
/// Replaced immediately by the router redirect once auth is determined.
/// Never shown to the user for more than ~200ms.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Orbital ring icon
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: SwasthioColors.accentPrimary.withOpacity(0.6),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.hub_outlined,
                color: SwasthioColors.accentPrimary,
                size: 36,
              ),
            )
                .animate(onPlay: (c) => c.repeat())
                .shimmer(
                  duration: 1800.ms,
                  color: SwasthioColors.accentPrimary.withOpacity(0.4),
                ),
            const SizedBox(height: 20),
            Text(
              'swasthio',
              style: SwasthioTypography.headingLg.copyWith(
                color: SwasthioColors.textPrimary,
                letterSpacing: 2,
              ),
            ).animate().fadeIn(duration: 400.ms),
          ],
        ),
      ),
    );
  }
}
