import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';

/// A8 — Onboarding Complete
/// Emotional handoff — "your orbit is live."
/// The ecosystem graph reveals with nodes coalescing.
class OnboardingCompleteScreen extends ConsumerStatefulWidget {
  const OnboardingCompleteScreen({super.key});

  @override
  ConsumerState<OnboardingCompleteScreen> createState() =>
      _OnboardingCompleteScreenState();
}

class _OnboardingCompleteScreenState extends ConsumerState<OnboardingCompleteScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbitController;

  @override
  void initState() {
    super.initState();
    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    // Success haptic after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      HapticFeedback.mediumImpact();
      Future.delayed(const Duration(milliseconds: 300), () {
        HapticFeedback.lightImpact();
      });
    });
  }

  @override
  void dispose() {
    _orbitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.0, -0.1),
                radius: 1.0,
                colors: [
                  Color(0xFF0D1E35),
                  SwasthioColors.surfaceBase,
                ],
              ),
            ),
          ),

          // Orbit animation
          AnimatedBuilder(
            animation: _orbitController,
            builder: (context, _) => CustomPaint(
              painter: _CompletedOrbitPainter(progress: _orbitController.value),
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: SwasthioSpacing.screenH),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),

                  // Check mark
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: SwasthioColors.accentVital.withOpacity(0.12),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: SwasthioColors.accentVital.withOpacity(0.5),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: SwasthioColors.accentVital.withOpacity(0.2),
                          blurRadius: 32,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: SwasthioColors.accentVital,
                      size: 36,
                    ),
                  )
                      .animate()
                      .scale(
                        delay: 400.ms,
                        begin: const Offset(0.5, 0.5),
                        end: const Offset(1, 1),
                        duration: 500.ms,
                        curve: Curves.easeOutBack,
                      )
                      .fadeIn(delay: 400.ms, duration: 300.ms),

                  const SizedBox(height: SwasthioSpacing.s6),

                  Text(
                    'Your orbit is live',
                    style: SwasthioTypography.displayMd.copyWith(
                      color: SwasthioColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  )
                      .animate()
                      .fadeIn(delay: 700.ms, duration: 500.ms)
                      .slideY(begin: 0.1, end: 0),

                  const SizedBox(height: SwasthioSpacing.s3),

                  Text(
                    'Your health ecosystem is set up.\nYou are the center of it all.',
                    style: SwasthioTypography.bodyLg.copyWith(
                      color: SwasthioColors.textSecondary,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 900.ms, duration: 500.ms),

                  const Spacer(flex: 3),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ref
                            .read(authNotifierProvider.notifier)
                            .completeOnboarding();
                        // Router's redirect guard navigates to /hub automatically
                      },
                      child: const Text('Enter my ecosystem'),
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 1200.ms, duration: 500.ms)
                      .slideY(begin: 0.1, end: 0),

                  const SizedBox(height: SwasthioSpacing.s12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompletedOrbitPainter extends CustomPainter {
  const _CompletedOrbitPainter({required this.progress});

  final double progress;

  static const _pi = 3.14159265358979;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.42);
    final angle = progress * 2 * _pi;

    final colors = [
      SwasthioColors.accentPrimary,
      SwasthioColors.accentAmber,
      SwasthioColors.accentVital,
      SwasthioColors.accentViolet,
      SwasthioColors.accentCrimson,
    ];

    // Orbit rings
    for (final radius in [90.0, 140.0]) {
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = SwasthioColors.accentPrimary.withOpacity(0.05)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }

    // Center glow
    canvas.drawCircle(
      center,
      40,
      Paint()
        ..color = SwasthioColors.accentPrimary.withOpacity(0.07)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 28),
    );

    // Center node
    canvas.drawCircle(
      center,
      28,
      Paint()..color = SwasthioColors.surface02,
    );
    canvas.drawCircle(
      center,
      28,
      Paint()
        ..color = SwasthioColors.accentVital.withOpacity(0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // 5 actor nodes on two orbits
    for (int i = 0; i < 5; i++) {
      final radius = i < 3 ? 90.0 : 140.0;
      final offsetAngle = i < 3 ? (i * 2 * _pi / 3) : ((i - 3) * _pi);
      final nodeAngle = angle + offsetAngle;
      final x = center.dx + radius * _cos(nodeAngle);
      final y = center.dy + radius * _sin(nodeAngle);
      final pos = Offset(x, y);

      // Edge
      canvas.drawLine(
        center,
        pos,
        Paint()
          ..color = colors[i].withOpacity(0.15)
          ..strokeWidth = 1,
      );

      // Glow
      canvas.drawCircle(
        pos,
        13,
        Paint()
          ..color = colors[i].withOpacity(0.1)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );

      // Node
      canvas.drawCircle(pos, 9, Paint()..color = SwasthioColors.surface02);
      canvas.drawCircle(
        pos,
        9,
        Paint()
          ..color = colors[i].withOpacity(0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }
  }

  double _cos(double r) =>
      _approxCos(r % (2 * _pi));

  double _approxCos(double x) {
    if (x < 0) x = -x;
    if (x > _pi) x = 2 * _pi - x;
    if (x > _pi / 2) return -_approxCosQ((_pi - x));
    return _approxCosQ(x);
  }

  double _approxCosQ(double x) {
    return 1.0 - (x * x * 0.5) + (x * x * x * x / 24.0);
  }

  double _sin(double r) => _cos(_pi / 2 - r);

  @override
  bool shouldRepaint(_CompletedOrbitPainter old) => old.progress != progress;
}
