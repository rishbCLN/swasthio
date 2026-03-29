import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'dart:math' as math;

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../../../shared/models/medication.dart' show DoseStatus;

// ── Local display model for Phase 1 seed data ─────────────────────────────────

class _MedEntry {
  const _MedEntry({
    required this.id,
    required this.name,
    required this.dosage,
    required this.times,
    required this.refillDaysLeft,
    this.instructions,
    this.prescribedBy,
  });

  final String id;
  final String name;
  final String dosage;
  final List<String> times;
  final int refillDaysLeft;
  final String? instructions;
  final String? prescribedBy;

  bool get isLowRefill => refillDaysLeft <= 7;
}

/// D1 — Medication Schedule Screen
/// Daily medication grid, adherence ring, missed dose handling.
class MedicationScheduleScreen extends StatefulWidget {
  const MedicationScheduleScreen({super.key});

  @override
  State<MedicationScheduleScreen> createState() =>
      _MedicationScheduleScreenState();
}

class _MedicationScheduleScreenState extends State<MedicationScheduleScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ringController;

  int _selectedSectionIndex = 0; // 0=Today, 1=Week, 2=All

  // Seed medications for Phase 1
  late final List<_MedEntry> _medications = [
    const _MedEntry(
      id: 'm1',
      name: 'Metformin',
      dosage: '500mg',
      times: ['08:00', '20:00'],
      refillDaysLeft: 14,
      instructions: 'Take with meals',
      prescribedBy: 'Dr. Priya Sharma',
    ),
    const _MedEntry(
      id: 'm2',
      name: 'Losartan',
      dosage: '50mg',
      times: ['09:00'],
      refillDaysLeft: 3,
      instructions: 'Take in the morning',
      prescribedBy: 'Dr. Priya Sharma',
    ),
    const _MedEntry(
      id: 'm3',
      name: 'Vitamin D3',
      dosage: '2000 IU',
      times: ['13:00'],
      refillDaysLeft: 30,
      instructions: 'Take with food',
    ),
  ];

  // Dose records for today
  late final Map<String, DoseStatus> _doseStatus = {
    'm1_08:00': DoseStatus.taken,
    'm1_20:00': DoseStatus.upcoming,
    'm2_09:00': DoseStatus.due,
    'm3_13:00': DoseStatus.missed,
  };

  int get _takenCount => _doseStatus.values.where((s) => s == DoseStatus.taken).length;
  int get _totalDueCount =>
      _doseStatus.values.where((s) => s != DoseStatus.upcoming).length;

  double get _adherence =>
      _totalDueCount == 0 ? 1.0 : _takenCount / _totalDueCount;

  @override
  void initState() {
    super.initState();
    _ringController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
  }

  @override
  void dispose() {
    _ringController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lowRefill =
        _medications.where((m) => m.isLowRefill).toList();

    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
        ),
        title: Text(
          'Medications',
          style: SwasthioTypography.headingMd
              .copyWith(color: SwasthioColors.textPrimary),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded),
            tooltip: 'Add medication',
          ),
        ],
      ),
      body: ListView(
        padding:
            const EdgeInsets.symmetric(horizontal: SwasthioSpacing.screenH),
        children: [
          // ── Adherence Ring ─────────────────────────────────────────────
          _AdherenceRing(
            controller: _ringController,
            adherence: _adherence,
            takenCount: _takenCount,
            totalCount: _doseStatus.length,
          ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.05),

          const SizedBox(height: SwasthioSpacing.s6),

          // ── Low refill alerts ──────────────────────────────────────────
          if (lowRefill.isNotEmpty)
            _RefillAlert(medications: lowRefill)
                .animate()
                .fadeIn(delay: 200.ms, duration: 300.ms),

          if (lowRefill.isNotEmpty)
            const SizedBox(height: SwasthioSpacing.s5),

          // ── Section tabs ───────────────────────────────────────────────
          _SectionTabs(
            selectedIndex: _selectedSectionIndex,
            onChanged: (i) => setState(() => _selectedSectionIndex = i),
          ),

          const SizedBox(height: SwasthioSpacing.s4),

          // ── Dose cards ─────────────────────────────────────────────────
          ..._buildDoseCards(),

          const SizedBox(height: SwasthioSpacing.s8),
        ],
      ),
    );
  }

  List<Widget> _buildDoseCards() {
    final cards = <Widget>[];
    var i = 0;
    for (final med in _medications) {
      for (final time in med.times) {
        final key = '${med.id}_$time';
        final status = _doseStatus[key] ?? DoseStatus.upcoming;
        cards.add(
          _DoseCard(
            medication: med,
            time: time,
            status: status,
            index: i++,
            onStatusChange: (s) =>
                setState(() => _doseStatus[key] = s),
          ),
        );
      }
    }
    return cards;
  }
}

// ── Adherence Ring ────────────────────────────────────────────────────────────

class _AdherenceRing extends StatelessWidget {
  const _AdherenceRing({
    required this.controller,
    required this.adherence,
    required this.takenCount,
    required this.totalCount,
  });

  final AnimationController controller;
  final double adherence;
  final int takenCount;
  final int totalCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SwasthioSpacing.s6),
      decoration: BoxDecoration(
        color: SwasthioColors.surface01,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SwasthioColors.borderSubtle),
      ),
      child: Row(
        children: [
          // Ring painter
          SizedBox(
            width: 88,
            height: 88,
            child: AnimatedBuilder(
              animation: controller,
              builder: (context, _) {
                return CustomPaint(
                  painter: _RingPainter(
                    progress: adherence * controller.value,
                    ringColor: adherence >= 0.8
                        ? SwasthioColors.accentVital
                        : SwasthioColors.accentAmber,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${(adherence * 100).round()}%',
                          style: SwasthioTypography.headingLg.copyWith(
                            color: SwasthioColors.textPrimary,
                            fontSize: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: SwasthioSpacing.s6),

          // Stats
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Today\'s Adherence',
                  style: SwasthioTypography.headingSm
                      .copyWith(color: SwasthioColors.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  '$takenCount of $totalCount doses taken',
                  style: SwasthioTypography.bodyMd
                      .copyWith(color: SwasthioColors.textSecondary),
                ),
                const SizedBox(height: SwasthioSpacing.s3),
                Row(
                  children: [
                    _StatPill(
                      label: 'Taken',
                      count: takenCount,
                      color: SwasthioColors.accentVital,
                    ),
                    const SizedBox(width: SwasthioSpacing.s2),
                    _StatPill(
                      label: 'Due',
                      count: totalCount - takenCount,
                      color: SwasthioColors.accentAmber,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.progress, required this.ringColor});

  final double progress;
  final Color ringColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;
    const strokeWidth = 7.0;

    // Background track
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..color = SwasthioColors.borderSubtle,
    );

    // Progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..color = ringColor,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.ringColor != ringColor;
}

class _StatPill extends StatelessWidget {
  const _StatPill(
      {required this.label, required this.count, required this.color});

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '$count $label',
        style:
            SwasthioTypography.labelSm.copyWith(color: color, fontSize: 11),
      ),
    );
  }
}

// ── Refill Alert ──────────────────────────────────────────────────────────────

class _RefillAlert extends StatelessWidget {
  const _RefillAlert({required this.medications});

  final List<_MedEntry> medications;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SwasthioSpacing.s4),
      decoration: BoxDecoration(
        color: SwasthioColors.accentAmber.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: SwasthioColors.accentAmber.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_pharmacy_outlined,
              color: SwasthioColors.accentAmber, size: 20),
          const SizedBox(width: SwasthioSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Refill needed soon',
                  style: SwasthioTypography.labelLg.copyWith(
                      color: SwasthioColors.accentAmber),
                ),
                const SizedBox(height: 2),
                Text(
                  medications.map((m) => m.name).join(', '),
                  style: SwasthioTypography.bodySm
                      .copyWith(color: SwasthioColors.textSecondary),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              'Reorder',
              style: SwasthioTypography.labelLg
                  .copyWith(color: SwasthioColors.accentAmber),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Section Tabs ──────────────────────────────────────────────────────────────

class _SectionTabs extends StatelessWidget {
  const _SectionTabs(
      {required this.selectedIndex, required this.onChanged});

  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    const labels = ['Today', 'This Week', 'All'];
    return Row(
      children: List.generate(labels.length, (i) {
        final isSelected = i == selectedIndex;
        return GestureDetector(
          onTap: () => onChanged(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            margin: EdgeInsets.only(right: i < labels.length - 1 ? 8 : 0),
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? SwasthioColors.accentVital.withOpacity(0.12)
                  : SwasthioColors.surface02,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected
                    ? SwasthioColors.accentVital.withOpacity(0.4)
                    : SwasthioColors.borderSubtle,
              ),
            ),
            child: Text(
              labels[i],
              style: SwasthioTypography.labelLg.copyWith(
                color: isSelected
                    ? SwasthioColors.accentVital
                    : SwasthioColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
        );
      }),
    );
  }
}

// ── Dose Card ─────────────────────────────────────────────────────────────────

class _DoseCard extends StatelessWidget {
  const _DoseCard({
    required this.medication,
    required this.time,
    required this.status,
    required this.index,
    required this.onStatusChange,
  });

  final _MedEntry medication;
  final String time;
  final DoseStatus status;
  final int index;
  final ValueChanged<DoseStatus> onStatusChange;

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(status);
    final statusIcon = _statusIcon(status);

    return Container(
      margin: const EdgeInsets.only(bottom: SwasthioSpacing.s3),
      padding:
          const EdgeInsets.symmetric(horizontal: SwasthioSpacing.s4, vertical: SwasthioSpacing.s4),
      decoration: BoxDecoration(
        color: status == DoseStatus.missed
            ? SwasthioColors.accentCrimson.withOpacity(0.05)
            : SwasthioColors.surface01,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: status == DoseStatus.due
              ? SwasthioColors.accentVital.withOpacity(0.35)
              : SwasthioColors.borderSubtle,
          width: status == DoseStatus.due ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          // Time column
          SizedBox(
            width: 52,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: SwasthioTypography.monoMd.copyWith(
                    color: SwasthioColors.textPrimary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: 1,
            height: 36,
            color: SwasthioColors.borderSubtle,
            margin: const EdgeInsets.symmetric(horizontal: SwasthioSpacing.s3),
          ),

          // Med info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      medication.name,
                      style: SwasthioTypography.headingSm
                          .copyWith(color: SwasthioColors.textPrimary),
                    ),
                    const SizedBox(width: SwasthioSpacing.s2),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(
                        color: SwasthioColors.surface02,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        medication.dosage,
                        style: SwasthioTypography.labelSm.copyWith(
                          color: SwasthioColors.textTertiary,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                if (medication.instructions != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    medication.instructions!,
                    style: SwasthioTypography.bodySm
                        .copyWith(color: SwasthioColors.textTertiary),
                  ),
                ],
              ],
            ),
          ),

          // Status action
          _StatusButton(
            status: status,
            color: statusColor,
            icon: statusIcon,
            onTap: () {
              if (status == DoseStatus.due ||
                  status == DoseStatus.missed ||
                  status == DoseStatus.upcoming) {
                onStatusChange(DoseStatus.taken);
              }
            },
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: 120 + index * 50),
          duration: const Duration(milliseconds: 300),
        )
        .slideX(begin: 0.03, end: 0, curve: Curves.easeOutCubic);
  }

  Color _statusColor(DoseStatus s) {
    switch (s) {
      case DoseStatus.taken:
        return SwasthioColors.accentVital;
      case DoseStatus.due:
        return SwasthioColors.accentPrimary;
      case DoseStatus.missed:
        return SwasthioColors.accentCrimson;
      case DoseStatus.upcoming:
        return SwasthioColors.textTertiary;
      case DoseStatus.skipped:
        return SwasthioColors.accentAmber;
    }
  }

  IconData _statusIcon(DoseStatus s) {
    switch (s) {
      case DoseStatus.taken:
        return Icons.check_circle_rounded;
      case DoseStatus.due:
        return Icons.radio_button_unchecked_rounded;
      case DoseStatus.missed:
        return Icons.cancel_outlined;
      case DoseStatus.upcoming:
        return Icons.schedule_rounded;
      case DoseStatus.skipped:
        return Icons.remove_circle_outline_rounded;
    }
  }
}

class _StatusButton extends StatelessWidget {
  const _StatusButton({
    required this.status,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  final DoseStatus status;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isActionable = status != DoseStatus.taken;

    return GestureDetector(
      onTap: isActionable ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isActionable ? color.withOpacity(0.1) : color.withOpacity(0.05),
          shape: BoxShape.circle,
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}
