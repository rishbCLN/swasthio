import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../../../shared/models/care_event.dart';

/// C1 — Unified Care Timeline
/// Single chronological view across all care events, color-coded by category.
class TimelineScreen extends StatefulWidget {
  const TimelineScreen({super.key});

  @override
  State<TimelineScreen> createState() => _TimelineScreenState();
}

class _TimelineScreenState extends State<TimelineScreen> {
  CareEventType? _filter;

  List<CareEvent> _buildSeedEvents() {
    final now = DateTime.now();
    return [
      CareEvent(
        id: 'e1',
        type: CareEventType.appointment,
        title: 'Follow-up with Dr. Priya Sharma',
        timestamp: now.add(const Duration(days: 1)),
        summary: 'Quarterly diabetes review',
        actorName: 'Dr. Priya Sharma',
        severity: CareEventSeverity.info,
      ),
      CareEvent(
        id: 'e2',
        type: CareEventType.medication,
        title: 'Metformin 500mg — due',
        timestamp: now,
        summary: 'Evening dose',
        severity: CareEventSeverity.warning,
      ),
      CareEvent(
        id: 'e3',
        type: CareEventType.labResult,
        title: 'HbA1c result received',
        timestamp: now.subtract(const Duration(days: 1)),
        summary: 'HbA1c: 6.8% — within target',
        actorName: 'Metropolis Labs',
        severity: CareEventSeverity.info,
        attachmentCount: 1,
      ),
      CareEvent(
        id: 'e4',
        type: CareEventType.vital,
        title: 'Blood pressure logged',
        timestamp: now.subtract(const Duration(days: 1)),
        summary: '118/76 mmHg — Normal',
        severity: CareEventSeverity.info,
      ),
      CareEvent(
        id: 'e5',
        type: CareEventType.prescription,
        title: 'New prescription added',
        timestamp: now.subtract(const Duration(days: 7)),
        summary: 'Losartan 50mg added by Dr. Sharma',
        actorName: 'Dr. Priya Sharma',
        severity: CareEventSeverity.info,
        attachmentCount: 1,
      ),
    ]..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  late final List<CareEvent> _events = _buildSeedEvents();

  List<CareEvent> get _filteredEvents => _filter == null
      ? _events
      : _events.where((e) => e.type == _filter).toList();

  @override
  Widget build(BuildContext context) {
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
          'Timeline',
          style: SwasthioTypography.headingMd
              .copyWith(color: SwasthioColors.textPrimary),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded),
            tooltip: 'Add event',
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Category filter chips ──────────────────────────────────────
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                  horizontal: SwasthioSpacing.screenH),
              children: [
                _FilterChip(
                  label: 'All',
                  isSelected: _filter == null,
                  color: SwasthioColors.accentPrimary,
                  onTap: () => setState(() => _filter = null),
                ),
                _FilterChip(
                  label: 'Appointments',
                  isSelected: _filter == CareEventType.appointment,
                  color: SwasthioColors.accentPrimary,
                  onTap: () =>
                      setState(() => _filter = CareEventType.appointment),
                ),
                _FilterChip(
                  label: 'Labs',
                  isSelected: _filter == CareEventType.labResult,
                  color: SwasthioColors.accentAmber,
                  onTap: () =>
                      setState(() => _filter = CareEventType.labResult),
                ),
                _FilterChip(
                  label: 'Medications',
                  isSelected: _filter == CareEventType.medication,
                  color: SwasthioColors.accentVital,
                  onTap: () =>
                      setState(() => _filter = CareEventType.medication),
                ),
                _FilterChip(
                  label: 'Vitals',
                  isSelected: _filter == CareEventType.vital,
                  color: SwasthioColors.accentViolet,
                  onTap: () =>
                      setState(() => _filter = CareEventType.vital),
                ),
              ],
            ),
          ),

          const SizedBox(height: SwasthioSpacing.s3),

          // ── Timeline list ──────────────────────────────────────────────
          Expanded(
            child: _filteredEvents.isEmpty
                ? const _EmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: SwasthioSpacing.screenH),
                    itemCount: _filteredEvents.length,
                    itemBuilder: (context, index) {
                      return _TimelineEventItem(
                        event: _filteredEvents[index],
                        isFirst: index == 0,
                        isLast: index == _filteredEvents.length - 1,
                        index: index,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Filter Chip ───────────────────────────────────────────────────────────────

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(right: SwasthioSpacing.s2),
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withOpacity(0.15)
              : SwasthioColors.surface02,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? color.withOpacity(0.5)
                : SwasthioColors.borderSubtle,
          ),
        ),
        child: Text(
          label,
          style: SwasthioTypography.labelLg.copyWith(
            color:
                isSelected ? color : SwasthioColors.textSecondary,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

// ── Timeline Event Item ───────────────────────────────────────────────────────

class _TimelineEventItem extends StatelessWidget {
  const _TimelineEventItem({
    required this.event,
    required this.isFirst,
    required this.isLast,
    required this.index,
  });

  final CareEvent event;
  final bool isFirst;
  final bool isLast;
  final int index;

  @override
  Widget build(BuildContext context) {
    final typeColor = _typeColor(event.type);
    final typeIcon = _typeIcon(event.type);
    final isFuture = event.isFuture;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Timeline track ───────────────────────────────────────────
        SizedBox(
          width: 36,
          child: Column(
            children: [
              if (!isFirst)
                Container(
                    width: 1, height: 12, color: SwasthioColors.borderSubtle),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: typeColor.withOpacity(0.12),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: typeColor.withOpacity(isFuture ? 0.45 : 0.8),
                    width: isFuture ? 1 : 1.5,
                  ),
                ),
                child: Icon(typeIcon, color: typeColor, size: 15),
              ),
              if (!isLast)
                Container(
                  width: 1,
                  height: 56,
                  color: SwasthioColors.borderSubtle,
                ),
            ],
          ),
        ),

        const SizedBox(width: SwasthioSpacing.s3),

        // ── Event card ───────────────────────────────────────────────
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: SwasthioSpacing.s3),
            padding: const EdgeInsets.all(SwasthioSpacing.s4),
            decoration: BoxDecoration(
              color: isFuture
                  ? typeColor.withOpacity(0.05)
                  : SwasthioColors.surface01,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isFuture
                    ? typeColor.withOpacity(0.2)
                    : SwasthioColors.borderSubtle,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        event.title,
                        style: SwasthioTypography.headingSm
                            .copyWith(color: SwasthioColors.textPrimary),
                      ),
                    ),
                    if (event.attachmentCount > 0)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.attach_file_rounded,
                              size: 12,
                              color: SwasthioColors.textTertiary),
                          Text(
                            '${event.attachmentCount}',
                            style: SwasthioTypography.bodySm.copyWith(
                                color: SwasthioColors.textTertiary),
                          ),
                        ],
                      ),
                  ],
                ),

                if (event.summary != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    event.summary!,
                    style: SwasthioTypography.bodyMd.copyWith(
                        color: SwasthioColors.textSecondary),
                  ),
                ],

                const SizedBox(height: SwasthioSpacing.s2),

                Row(
                  children: [
                    if (event.actorName != null) ...[
                      Text(
                        event.actorName!,
                        style: SwasthioTypography.bodySm
                            .copyWith(color: SwasthioColors.textTertiary),
                      ),
                      const SizedBox(width: SwasthioSpacing.s2),
                      const _Dot(),
                      const SizedBox(width: SwasthioSpacing.s2),
                    ],
                    Text(
                      _formatDate(event.timestamp),
                      style: SwasthioTypography.bodySm
                          .copyWith(color: SwasthioColors.textTertiary),
                    ),
                    if (isFuture) ...[
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: typeColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Upcoming',
                          style: SwasthioTypography.labelSm.copyWith(
                              color: typeColor, fontSize: 10),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: 80 + index * 40),
          duration: const Duration(milliseconds: 320),
        )
        .slideX(begin: -0.04, end: 0, curve: Curves.easeOutCubic);
  }

  String _formatDate(DateTime dt) {
    final now = DateTime.now();
    final diff = dt.difference(now).inDays;
    if (diff.abs() < 1) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff == -1) return 'Yesterday';
    if (diff > 1) return 'In $diff days';
    return '${-diff} days ago';
  }

  Color _typeColor(CareEventType t) {
    switch (t) {
      case CareEventType.appointment:
        return SwasthioColors.accentPrimary;
      case CareEventType.labResult:
      case CareEventType.labOrder:
        return SwasthioColors.accentAmber;
      case CareEventType.medication:
        return SwasthioColors.accentVital;
      case CareEventType.vital:
        return SwasthioColors.accentViolet;
      case CareEventType.alert:
        return SwasthioColors.accentCrimson;
      case CareEventType.note:
      case CareEventType.prescription:
      case CareEventType.procedure:
        return SwasthioColors.textSecondary;
    }
  }

  IconData _typeIcon(CareEventType t) {
    switch (t) {
      case CareEventType.appointment:
        return Icons.calendar_today_outlined;
      case CareEventType.labResult:
      case CareEventType.labOrder:
        return Icons.science_outlined;
      case CareEventType.medication:
        return Icons.medication_outlined;
      case CareEventType.vital:
        return Icons.favorite_outline_rounded;
      case CareEventType.alert:
        return Icons.warning_amber_rounded;
      case CareEventType.note:
        return Icons.note_outlined;
      case CareEventType.prescription:
        return Icons.receipt_long_outlined;
      case CareEventType.procedure:
        return Icons.healing_outlined;
    }
  }
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) => Container(
        width: 2,
        height: 2,
        decoration: const BoxDecoration(
          color: SwasthioColors.textTertiary,
          shape: BoxShape.circle,
        ),
      );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.timeline_outlined,
              size: 48, color: SwasthioColors.textTertiary),
          const SizedBox(height: SwasthioSpacing.s3),
          Text(
            'No events found',
            style: SwasthioTypography.headingSm
                .copyWith(color: SwasthioColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
