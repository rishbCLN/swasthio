import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';

/// A1 — Welcome Splash
/// First impression screen. Nodes assemble into the ecosystem metaphor.
/// Auto-advances after 4 seconds or on tap.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _orbController;

  @override
  void initState() {
    super.initState();
    _orbController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();

    // Auto-advance after 4.5s
    Future.delayed(const Duration(milliseconds: 4500), () {
      if (mounted) context.go(SwasthioRoutes.intentSelection);
    });
  }

  @override
  void dispose() {
    _orbController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      body: GestureDetector(
        onTap: () => context.go(SwasthioRoutes.intentSelection),
        behavior: HitTestBehavior.opaque,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ── Background radial gradient ─────────────────────────────────
            const _HubGradientBackground(),

            // ── Animated orbit preview ────────────────────────────────────
            _OrbitPreviewPainter(controller: _orbController),

            // ── Content ───────────────────────────────────────────────────
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: SwasthioSpacing.screenH,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(flex: 3),

                    // Wordmark
                    Text(
                      'swasthio',
                      style: SwasthioTypography.displayLg.copyWith(
                        color: SwasthioColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 600.ms, duration: 700.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),

                    const SizedBox(height: SwasthioSpacing.s2),

                    // Tagline
                    Text(
                      'You. At the center.',
                      style: SwasthioTypography.headingMd.copyWith(
                        color: SwasthioColors.accentPrimary,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 900.ms, duration: 600.ms)
                        .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic),

                    const SizedBox(height: SwasthioSpacing.s4),

                    Text(
                      'Your health, your data,\nyour ecosystem.',
                      style: SwasthioTypography.bodyLg.copyWith(
                        color: SwasthioColors.textSecondary,
                        height: 1.6,
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 1200.ms, duration: 600.ms),

                    const Spacer(flex: 2),

                    // Skip / continue hint
                    Center(
                      child: Text(
                        'Tap anywhere to begin',
                        style: SwasthioTypography.bodySm.copyWith(
                          color: SwasthioColors.textTertiary,
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 1800.ms, duration: 500.ms),

                    const SizedBox(height: SwasthioSpacing.s12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HubGradientBackground extends StatelessWidget {
  const _HubGradientBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0.0, 0.2),
          radius: 1.2,
          colors: [
            SwasthioColors.gradientHubStart,
            SwasthioColors.gradientHubEnd,
          ],
        ),
      ),
    );
  }
}

class _OrbitPreviewPainter extends StatelessWidget {
  const _OrbitPreviewPainter({required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _OrbitPainter(progress: controller.value),
        );
      },
    );
  }
}

class _OrbitPainter extends CustomPainter {
  const _OrbitPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.72, size.height * 0.38);
    final angle = progress * 2 * 3.14159265;

    // Outer orbit ring (faint)
    final orbitPaint = Paint()
      ..color = SwasthioColors.accentPrimary.withOpacity(0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawCircle(center, 120, orbitPaint);
    canvas.drawCircle(center, 80, orbitPaint);

    // Center patient node glow
    final glowPaint = Paint()
      ..color = SwasthioColors.accentPrimary.withOpacity(0.08)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24);
    canvas.drawCircle(center, 36, glowPaint);

    // Center node
    final nodePaint = Paint()
      ..color = SwasthioColors.surface02
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 24, nodePaint);

    final ringPaint = Paint()
      ..color = SwasthioColors.accentPrimary.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, 24, ringPaint);

    // Orbiting nodes (4 visible actors)
    final actorColors = [
      SwasthioColors.accentPrimary,
      SwasthioColors.accentAmber,
      SwasthioColors.accentVital,
      SwasthioColors.accentViolet,
    ];

    for (int i = 0; i < 4; i++) {
      final nodeAngle = angle + (i * 3.14159265 * 0.5);
      final x = center.dx + 80 * _cos(nodeAngle);
      final y = center.dy + 80 * _sin(nodeAngle);
      final nodePos = Offset(x, y);

      // Edge
      final edgePaint = Paint()
        ..color = actorColors[i].withOpacity(0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
      canvas.drawLine(center, nodePos, edgePaint);

      // Node glow
      final actorGlow = Paint()
        ..color = actorColors[i].withOpacity(0.12)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(nodePos, 14, actorGlow);

      // Node fill
      final actorPaint = Paint()
        ..color = SwasthioColors.surface02;
      canvas.drawCircle(nodePos, 10, actorPaint);

      final actorRing = Paint()
        ..color = actorColors[i].withOpacity(0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5;
      canvas.drawCircle(nodePos, 10, actorRing);
    }
  }

  double _cos(double radians) => radians == 0
      ? 1.0
      : (radians < 3.14159265 / 2
          ? _approxCos(radians)
          : (radians < 3.14159265
              ? -_approxCos(3.14159265 - radians)
              : (radians < 3 * 3.14159265 / 2
                  ? -_approxCos(radians - 3.14159265)
                  : _approxCos(2 * 3.14159265 - radians))));

  double _approxCos(double x) {
    // Fast approximation using series (good enough for animation)
    return 1 - (x * x / 2) + (x * x * x * x / 24);
  }

  double _sin(double radians) => _cos(3.14159265 / 2 - radians);

  @override
  bool shouldRepaint(_OrbitPainter old) => old.progress != progress;
}
