import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'dart:async';
import 'dart:math' as math;

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';

/// E2 — SOS / Panic Screen
/// Hold-to-confirm with haptic escalation. Crimson flood-fill during hold.
/// Secondary actions: call contacts, share location, trigger siren mode.
class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen>
    with TickerProviderStateMixin {
  /// ------------- State --------------------------------------------------
  bool _isHolding = false;
  bool _triggered = false;
  double _holdProgress = 0.0;
  Timer? _holdTimer;
  int _countdown = 5;
  Timer? _countdownTimer;

  late final AnimationController _pulseController;
  late final AnimationController _floodController;
  late final AnimationController _triggerController;

  static const Duration _holdDuration = Duration(milliseconds: 2500);
  static const Duration _tapInterval = Duration(milliseconds: 16);

  /// ------------- Lifecycle ----------------------------------------------
  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _floodController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );

    _triggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    _countdownTimer?.cancel();
    _pulseController.dispose();
    _floodController.dispose();
    _triggerController.dispose();
    super.dispose();
  }

  /// ------------- Hold Logic ---------------------------------------------
  void _onHoldStart() {
    if (_triggered) return;
    setState(() => _isHolding = true);
    HapticFeedback.mediumImpact();
    _floodController.forward();

    _holdTimer = Timer.periodic(_tapInterval, (timer) {
      final elapsed = timer.tick * _tapInterval.inMilliseconds;
      final progress = (elapsed / _holdDuration.inMilliseconds).clamp(0.0, 1.0);

      // Escalating haptics
      if (timer.tick % 15 == 0 && progress < 1.0) {
        HapticFeedback.lightImpact();
      }
      if (timer.tick % 8 == 0 && progress > 0.7) {
        HapticFeedback.heavyImpact();
      }

      if (mounted) {
        setState(() => _holdProgress = progress);
      }

      if (progress >= 1.0) {
        timer.cancel();
        _onSosTriggered();
      }
    });
  }

  void _onHoldEnd() {
    if (_triggered) return;
    _holdTimer?.cancel();
    HapticFeedback.lightImpact();
    _floodController.animateTo(0, duration: const Duration(milliseconds: 400));
    setState(() {
      _isHolding = false;
      _holdProgress = 0.0;
    });
  }

  void _onSosTriggered() {
    HapticFeedback.vibrate();
    setState(() {
      _triggered = true;
      _holdProgress = 1.0;
    });
    _triggerController.forward();

    // Countdown to cancel
    _countdown = 5;
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (mounted) {
        setState(() => _countdown--);
      }
      if (_countdown <= 0) {
        t.cancel();
        // TODO: actual SOS dispatch
      }
    });
  }

  void _cancelSos() {
    _countdownTimer?.cancel();
    HapticFeedback.mediumImpact();
    _floodController.animateTo(0, duration: const Duration(milliseconds: 600));
    _triggerController.reverse();
    setState(() {
      _triggered = false;
      _holdProgress = 0.0;
      _isHolding = false;
    });
  }

  /// ------------- Build --------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      body: Stack(
        children: [
          // ── Crimson flood fill ─────────────────────────────────────
          AnimatedBuilder(
            animation: _floodController,
            builder: (context, _) {
              return Positioned.fill(
                child: Container(
                  color: SwasthioColors.accentCrimson
                      .withOpacity(0.08 * _floodController.value),
                ),
              );
            },
          ),

          // ── Main Content ───────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: SwasthioSpacing.screenH,
                      vertical: SwasthioSpacing.s4),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.close_rounded),
                        color: SwasthioColors.textSecondary,
                      ),
                      const Spacer(),
                      Text(
                        'SOS',
                        style: SwasthioTypography.headingMd.copyWith(
                          color: SwasthioColors.accentCrimson,
                          letterSpacing: 3,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                const Spacer(),

                // Title / status
                if (!_triggered)
                  Column(
                    children: [
                      Text(
                        'Hold to send SOS',
                        style: SwasthioTypography.headingLg
                            .copyWith(color: SwasthioColors.textPrimary),
                      ).animate().fadeIn(),
                      const SizedBox(height: SwasthioSpacing.s2),
                      Text(
                        'Sends alert to contacts & shares location',
                        style: SwasthioTypography.bodyMd
                            .copyWith(color: SwasthioColors.textSecondary),
                      ).animate().fadeIn(delay: 150.ms),
                    ],
                  )
                else
                  Column(
                    children: [
                      Text(
                        'SOS Sending in',
                        style: SwasthioTypography.headingLg
                            .copyWith(color: SwasthioColors.textPrimary),
                      ),
                      const SizedBox(height: SwasthioSpacing.s2),
                      AnimatedBuilder(
                        animation: _triggerController,
                        builder: (context, _) {
                          return Text(
                            '$_countdown',
                            style: const TextStyle(
                              fontFamily: 'Sora',
                              fontSize: 80,
                              fontWeight: FontWeight.w700,
                              color: SwasthioColors.accentCrimson,
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                const SizedBox(height: SwasthioSpacing.s10),

                // ── Hold Button ──────────────────────────────────────
                _HoldButton(
                  progress: _holdProgress,
                  isHolding: _isHolding,
                  triggered: _triggered,
                  pulseController: _pulseController,
                  onHoldStart: _onHoldStart,
                  onHoldEnd: _onHoldEnd,
                ),

                const SizedBox(height: SwasthioSpacing.s6),

                if (_triggered)
                  TextButton(
                    onPressed: _cancelSos,
                    child: Text(
                      'Cancel SOS',
                      style: SwasthioTypography.headingSm.copyWith(
                          color: SwasthioColors.textSecondary),
                    ),
                  ).animate().fadeIn()
                else
                  Text(
                    'Release to cancel',
                    style: SwasthioTypography.bodyMd
                        .copyWith(color: SwasthioColors.textTertiary),
                  ),

                const Spacer(),

                // ── Secondary Actions ────────────────────────────────
                if (!_triggered)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      SwasthioSpacing.screenH,
                      0,
                      SwasthioSpacing.screenH,
                      SwasthioSpacing.s6,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _QuickAction(
                          icon: Icons.phone_in_talk_rounded,
                          label: 'Call 108',
                          color: SwasthioColors.accentVital,
                          onTap: () {},
                        ),
                        const SizedBox(width: SwasthioSpacing.s4),
                        _QuickAction(
                          icon: Icons.location_on_rounded,
                          label: 'Share Location',
                          color: SwasthioColors.accentPrimary,
                          onTap: () {},
                        ),
                        const SizedBox(width: SwasthioSpacing.s4),
                        _QuickAction(
                          icon: Icons.badge_outlined,
                          label: 'Show Card',
                          color: SwasthioColors.accentAmber,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 300.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Hold Button ───────────────────────────────────────────────────────────────

class _HoldButton extends StatelessWidget {
  const _HoldButton({
    required this.progress,
    required this.isHolding,
    required this.triggered,
    required this.pulseController,
    required this.onHoldStart,
    required this.onHoldEnd,
  });

  final double progress;
  final bool isHolding;
  final bool triggered;
  final AnimationController pulseController;
  final VoidCallback onHoldStart;
  final VoidCallback onHoldEnd;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: (_) => onHoldStart(),
      onLongPressEnd: (_) => onHoldEnd(),
      onLongPressCancel: onHoldEnd,
      child: AnimatedBuilder(
        animation: Listenable.merge([pulseController]),
        builder: (context, _) {
          final pulseValue = pulseController.value;
          final outerRadius = 100.0 + (isHolding ? 0 : pulseValue * 12);

          return CustomPaint(
            painter: _HoldButtonPainter(
              progress: progress,
              isHolding: isHolding,
              triggered: triggered,
              outerRadius: outerRadius,
            ),
            size: const Size(200, 200),
            child: SizedBox(
              width: 200,
              height: 200,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      triggered
                          ? Icons.emergency_share_rounded
                          : Icons.sos_rounded,
                      color: Colors.white,
                      size: triggered ? 48 : 40,
                    ),
                    if (!triggered && progress > 0) ...[
                      const SizedBox(height: 6),
                      Text(
                        '${(progress * 100).round()}%',
                        style: SwasthioTypography.monoMd.copyWith(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HoldButtonPainter extends CustomPainter {
  _HoldButtonPainter({
    required this.progress,
    required this.isHolding,
    required this.triggered,
    required this.outerRadius,
  });

  final double progress;
  final bool isHolding;
  final bool triggered;
  final double outerRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const innerRadius = 70.0;

    // Outer pulse ring
    canvas.drawCircle(
      center,
      outerRadius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = SwasthioColors.accentCrimson.withOpacity(0.25),
    );

    // Background circle
    canvas.drawCircle(
      center,
      innerRadius,
      Paint()
        ..color = isHolding || triggered
            ? SwasthioColors.accentCrimson.withOpacity(0.85)
            : SwasthioColors.accentCrimson.withOpacity(0.15),
    );

    // Border
    canvas.drawCircle(
      center,
      innerRadius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = SwasthioColors.accentCrimson.withOpacity(0.6),
    );

    // Progress arc
    if (progress > 0 && progress < 1.0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: innerRadius + 8),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round
          ..color = SwasthioColors.accentCrimson,
      );
    }
  }

  @override
  bool shouldRepaint(_HoldButtonPainter old) =>
      old.progress != progress ||
      old.isHolding != isHolding ||
      old.triggered != triggered ||
      old.outerRadius != outerRadius;
}

// ── Quick Actions ─────────────────────────────────────────────────────────────

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: SwasthioTypography.bodySm
                .copyWith(color: SwasthioColors.textSecondary, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
