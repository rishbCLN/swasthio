import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../shared/models/ecosystem_actor.dart';
import '../providers/hub_provider.dart';

/// The Living Ecosystem Graph — Swasthio's signature interaction.
///
/// A consent-aware, physics-inspired visualization of the patient's
/// health network. The patient occupies the immovable center node.
/// All actors orbit at distances reflecting their data-flow frequency.
///
/// Connection edges encode consent state through:
///   - solid + animated particles = active consent
///   - dashed + slow pulse = pending consent
///   - faint dotted = actor exists, no data channel
///
/// Physics:
///   - Node idle: gentle sinusoidal orbit rotation
///   - Tap: shared-element expansion to bottom sheet
///   - Alert state: distress pulse (faster, higher amplitude)
///   - Offline: edges dim to 20%, faint "no signal" ring on center
class EcosystemGraph extends ConsumerStatefulWidget {
  const EcosystemGraph({
    super.key,
    this.onActorTap,
  });

  final ValueChanged<EcosystemActor>? onActorTap;

  @override
  ConsumerState<EcosystemGraph> createState() => _EcosystemGraphState();
}

class _EcosystemGraphState extends ConsumerState<EcosystemGraph>
    with TickerProviderStateMixin {
  late final AnimationController _orbitController;
  late final AnimationController _pulseController;
  late final AnimationController _particleController;

  int? _hoveredIndex;
  Offset _tapOffset = Offset.zero;

  static const double _innerOrbitRadius = 95;
  static const double _outerOrbitRadius = 155;
  static const double _centerNodeRadius = 30;
  static const double _actorNodeRadius = 20;

  @override
  void initState() {
    super.initState();
    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 32),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _orbitController.dispose();
    _pulseController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final actors = ref.watch(ecosystemActorsProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final cx = constraints.maxWidth / 2;
        final cy = constraints.maxHeight / 2;

        return GestureDetector(
          onTapDown: (d) => setState(() => _tapOffset = d.localPosition),
          child: AnimatedBuilder(
            animation: Listenable.merge([
              _orbitController,
              _pulseController,
              _particleController,
            ]),
            builder: (context, _) {
              return Stack(
                children: [
                  // ── Graph painter ─────────────────────────────────────
                  CustomPaint(
                    size: Size(constraints.maxWidth, constraints.maxHeight),
                    painter: _EcosystemPainter(
                      actors: actors,
                      orbitProgress: _orbitController.value,
                      pulseProgress: _pulseController.value,
                      particleProgress: _particleController.value,
                      hoveredIndex: _hoveredIndex,
                      innerRadius: _innerOrbitRadius,
                      outerRadius: _outerOrbitRadius,
                      centerNodeRadius: _centerNodeRadius,
                      actorNodeRadius: _actorNodeRadius,
                    ),
                  ),

                  // ── User photo — center of the ecosystem ──────────────
                  Positioned(
                    left: cx - _centerNodeRadius,
                    top: cy - _centerNodeRadius,
                    width: _centerNodeRadius * 2,
                    height: _centerNodeRadius * 2,
                    child: ClipOval(
                      child: Image.network(
                        'https://i.pravatar.cc/60?img=12',
                        fit: BoxFit.cover,
                        // Fallback if network is unavailable
                        errorBuilder: (_, __, ___) => Container(
                          color: SwasthioColors.surface03,
                          child: const Icon(
                            Icons.person_rounded,
                            color: SwasthioColors.accentPrimary,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  /// Returns the screen-space position of an actor node.
  Offset _actorPosition(
    Offset center,
    int index,
    int innerCount,
    double orbitProgress,
  ) {
    final isInner = index < innerCount;
    final radius = isInner ? _innerOrbitRadius : _outerOrbitRadius;
    final count = isInner ? innerCount : (5 - innerCount).clamp(1, 10);
    final localIndex = isInner ? index : index - innerCount;
    final baseAngle = localIndex * (2 * math.pi / count);
    final animAngle = orbitProgress * 2 * math.pi;
    final angle = baseAngle + animAngle;

    return center +
        Offset(
          radius * math.cos(angle),
          radius * math.sin(angle),
        );
  }
}

// ── Painter ─────────────────────────────────────────────────────────────────

class _EcosystemPainter extends CustomPainter {
  const _EcosystemPainter({
    required this.actors,
    required this.orbitProgress,
    required this.pulseProgress,
    required this.particleProgress,
    required this.innerRadius,
    required this.outerRadius,
    required this.centerNodeRadius,
    required this.actorNodeRadius,
    this.hoveredIndex,
  });

  final List<EcosystemActor> actors;
  final double orbitProgress;
  final double pulseProgress;
  final double particleProgress;
  final double innerRadius;
  final double outerRadius;
  final double centerNodeRadius;
  final double actorNodeRadius;
  final int? hoveredIndex;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // ── 1. Background particle field (depth layer 1) ─────────────────────
    _drawParticleField(canvas, size, center);

    // ── 2. Orbit guide rings (subtle) ───────────────────────────────────
    _drawOrbitRings(canvas, center);

    // ── 3. Connection edges ─────────────────────────────────────────────
    for (int i = 0; i < actors.length; i++) {
      final actorPos = _actorNodePos(center, i);
      _drawEdge(canvas, center, actorPos, actors[i]);
    }

    // ── 4. Data-flow particles on edges ─────────────────────────────────
    for (int i = 0; i < actors.length; i++) {
      if (actors[i].consentGranted && actors[i].dataFlowFrequency > 0.2) {
        final actorPos = _actorNodePos(center, i);
        _drawEdgeParticles(canvas, center, actorPos, actors[i], i);
      }
    }

    // ── 5. Actor nodes ──────────────────────────────────────────────────
    for (int i = 0; i < actors.length; i++) {
      final actorPos = _actorNodePos(center, i);
      _drawActorNode(canvas, actorPos, actors[i], i == hoveredIndex);
    }

    // ── 6. Center patient node ──────────────────────────────────────────
    _drawCenterNode(canvas, center, size);
  }

  void _drawParticleField(Canvas canvas, Size size, Offset center) {
    final rng = math.Random(42); // Fixed seed for stable positions
    final paint = Paint()..color = SwasthioColors.accentPrimary.withOpacity(0.06);

    for (int i = 0; i < 24; i++) {
      final x = rng.nextDouble() * size.width;
      final y = rng.nextDouble() * size.height;
      final phase = rng.nextDouble();
      final r = 1.0 + rng.nextDouble() * 1.5;
      final opacity = 0.03 +
          0.05 * math.sin((particleProgress + phase) * 2 * math.pi);
      canvas.drawCircle(
        Offset(x, y),
        r,
        Paint()
          ..color = SwasthioColors.accentPrimary.withOpacity(opacity.clamp(0, 1)),
      );
    }
  }

  void _drawOrbitRings(Canvas canvas, Offset center) {
    final paint = Paint()
      ..color = SwasthioColors.accentPrimary.withOpacity(0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawCircle(center, innerRadius, paint);
    canvas.drawCircle(center, outerRadius, paint);
  }

  void _drawEdge(
      Canvas canvas, Offset from, Offset to, EcosystemActor actor) {
    late Paint paint;
    late bool dashed;

    if (!actor.isConnected) {
      paint = Paint()
        ..color = SwasthioColors.textTertiary.withOpacity(0.12)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8;
      dashed = true;
    } else if (actor.consentGranted) {
      final alpha = 0.25 + actor.dataFlowFrequency * 0.3;
      final w = 1.0 + actor.dataFlowFrequency * 2.5;
      paint = Paint()
        ..color = _actorColor(actor.category).withOpacity(alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w;
      dashed = false;
    } else {
      // Connected, no consent
      paint = Paint()
        ..color = _actorColor(actor.category).withOpacity(0.12)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
      // Draw dashed manually for pending
      dashed = true;
    }

    if (!dashed) {
      // Smooth bezier edge
      final path = Path();
      final mid = Offset(
        (from.dx + to.dx) / 2 + (to.dy - from.dy) * 0.15,
        (from.dy + to.dy) / 2 - (to.dx - from.dx) * 0.15,
      );
      path.moveTo(from.dx, from.dy);
      path.quadraticBezierTo(mid.dx, mid.dy, to.dx, to.dy);
      canvas.drawPath(path, paint);
    } else {
      _drawDashedLine(canvas, from, to, paint);
    }
  }

  void _drawDashedLine(Canvas canvas, Offset from, Offset to, Paint paint) {
    const dashLength = 4.0;
    const gapLength = 4.0;
    final direction = to - from;
    final length = direction.distance;
    final unit = direction / length;

    double drawn = 0;
    bool drawing = true;

    while (drawn < length) {
      final segLength =
          drawing ? dashLength : gapLength;
      final end = drawn + segLength;
      if (drawing) {
        canvas.drawLine(
          from + unit * drawn,
          from + unit * end.clamp(0, length),
          paint,
        );
      }
      drawn = end;
      drawing = !drawing;
    }
  }

  void _drawEdgeParticles(
    Canvas canvas,
    Offset from,
    Offset to,
    EcosystemActor actor,
    int index,
  ) {
    final offset = (particleProgress + index * 0.2) % 1.0;
    final color = _actorColor(actor.category);

    for (int p = 0; p < 2; p++) {
      final t = ((offset + p * 0.5) % 1.0);
      final x = from.dx + (to.dx - from.dx) * t;
      final y = from.dy + (to.dy - from.dy) * t;
      final opacity = (math.sin(t * math.pi)).clamp(0.0, 1.0) * 0.7;

      canvas.drawCircle(
        Offset(x, y),
        2.5,
        Paint()..color = color.withOpacity(opacity),
      );
    }
  }

  void _drawActorNode(
    Canvas canvas,
    Offset pos,
    EcosystemActor actor,
    bool isHovered,
  ) {
    final color = _actorColor(actor.category);
    final scale = isHovered ? 1.25 : 1.0;
    final radius = actorNodeRadius * scale;

    if (actor.hasAlert) {
      // Distress pulse
      final alertPulse = 0.8 + pulseProgress * 0.4;
      canvas.drawCircle(
        pos,
        radius * alertPulse * 1.5,
        Paint()
          ..color = SwasthioColors.accentCrimson.withOpacity(0.08)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }

    // Glow
    canvas.drawCircle(
      pos,
      radius * 1.6,
      Paint()
        ..color = color.withOpacity(
            actor.isConnected ? 0.10 + pulseProgress * 0.05 : 0.04)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );

    // Node fill
    canvas.drawCircle(
      pos,
      radius,
      Paint()..color = SwasthioColors.surface02,
    );

    // Node border
    canvas.drawCircle(
      pos,
      radius,
      Paint()
        ..color = color.withOpacity(actor.isConnected ? 0.7 : 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = actor.isConnected ? 1.5 : 1.0,
    );

    // Alert badge
    if (actor.hasAlert) {
      canvas.drawCircle(
        pos + Offset(radius * 0.65, -radius * 0.65),
        5,
        Paint()..color = SwasthioColors.accentCrimson,
      );
    }

    // Category icon letter inside the node
    _drawNodeIcon(canvas, pos, actor);

    // Short name label below the node
    _drawNodeLabel(canvas, pos, actor.name);
  }

  void _drawNodeIcon(Canvas canvas, Offset pos, EcosystemActor actor) {
    final color = _actorColor(actor.category);
    final tp = TextPainter(
      text: TextSpan(
        text: _categoryIcon(actor.category),
        style: TextStyle(
          color: color.withOpacity(actor.isConnected ? 0.95 : 0.45),
          fontSize: 12,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, pos - Offset(tp.width / 2, tp.height / 2));
  }

  void _drawNodeLabel(Canvas canvas, Offset pos, String name) {
    // Skip "Dr." / "Ms." prefixes — use the first proper word
    final words = name.split(' ');
    final word = words.firstWhere(
      (w) => w.length > 2 && !w.endsWith('.'),
      orElse: () => words.first,
    );
    final label = word.length > 9 ? '${word.substring(0, 8)}…' : word;
    final tp = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          color: Color(0xFF6B7FA8),
          fontSize: 8.5,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: 64);
    tp.paint(canvas, pos + Offset(-tp.width / 2, actorNodeRadius + 4));
  }

  String _categoryIcon(ActorCategory category) {
    switch (category) {
      case ActorCategory.provider:  return '+';   // doctors
      case ActorCategory.lab:       return '◎';   // labs
      case ActorCategory.pharmacy:  return 'Rx';  // pharmacies
      case ActorCategory.hospital:  return 'H';   // hospitals
      case ActorCategory.caregiver: return '♥';   // caregivers
      case ActorCategory.insurer:   return '§';   // insurers
      case ActorCategory.wellness:  return '✦';   // wellness
      case ActorCategory.emergency: return '!';   // emergency
      case ActorCategory.community: return '⊕';   // community
    }
  }

  void _drawCenterNode(Canvas canvas, Offset center, Size size) {
    // Pulse ring (outer)
    final pulseRadius = centerNodeRadius * (1.4 + pulseProgress * 0.2);
    canvas.drawCircle(
      center,
      pulseRadius,
      Paint()
        ..color = SwasthioColors.accentPrimary.withOpacity(
            0.04 + pulseProgress * 0.03)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
    );

    // Status ring
    canvas.drawCircle(
      center,
      centerNodeRadius + 6,
      Paint()
        ..color = SwasthioColors.accentVital.withOpacity(0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round,
    );

    // Main glow
    canvas.drawCircle(
      center,
      centerNodeRadius + 2,
      Paint()
        ..color = SwasthioColors.accentPrimary.withOpacity(0.12)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16),
    );

    // Center fill
    canvas.drawCircle(
      center,
      centerNodeRadius,
      Paint()..color = SwasthioColors.surface03,
    );

    // Center border — bioluminescent double ring
    canvas.drawCircle(
      center,
      centerNodeRadius,
      Paint()
        ..color = SwasthioColors.accentPrimary.withOpacity(0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  Offset _actorNodePos(Offset center, int index) {
    final innerCount = (actors.length * 0.6).ceil().clamp(1, 4);
    final isInner = index < innerCount;
    final radius = isInner ? innerRadius : outerRadius;
    final count = isInner ? innerCount : (actors.length - innerCount).clamp(1, 8);
    final localIndex = isInner ? index : index - innerCount;
    final baseAngle = localIndex * (2 * math.pi / count);
    final animAngle = orbitProgress * 2 * math.pi;
    final angle = baseAngle + animAngle;

    return center +
        Offset(
          radius * math.cos(angle),
          radius * math.sin(angle),
        );
  }

  Color _actorColor(ActorCategory category) {
    switch (category) {
      case ActorCategory.provider:
        return SwasthioColors.accentPrimary;   // Azure blue — doctors
      case ActorCategory.lab:
        return SwasthioColors.accentAmber;     // Warm orange — labs
      case ActorCategory.pharmacy:
        return SwasthioColors.accentViolet;    // Violet purple — pharmacies
      case ActorCategory.hospital:
        return SwasthioColors.accentVital;     // Teal green — hospitals
      case ActorCategory.caregiver:
        return const Color(0xFFF472B6);        // Pink — caregivers
      case ActorCategory.insurer:
        return const Color(0xFF94A3B8);        // Slate — insurers
      case ActorCategory.wellness:
        return const Color(0xFF34D399);        // Emerald — wellness
      case ActorCategory.emergency:
        return SwasthioColors.accentCrimson;   // Red — emergency
      case ActorCategory.community:
        return const Color(0xFF38BDF8);        // Sky blue — community
    }
  }

  @override
  bool shouldRepaint(_EcosystemPainter old) =>
      old.orbitProgress != orbitProgress ||
      old.pulseProgress != pulseProgress ||
      old.particleProgress != particleProgress ||
      old.hoveredIndex != hoveredIndex ||
      old.actors != actors;
}
