import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../../../shared/models/ecosystem_actor.dart';
import '../providers/hub_provider.dart';
import '../widgets/ecosystem_graph.dart';

/// B1 — Dynamic Patient Hub
/// The living home screen — the ecosystem at a glance.
/// Navigation hub for the entire app — not a tab bar.
class HubScreen extends ConsumerStatefulWidget {
  const HubScreen({super.key});

  @override
  ConsumerState<HubScreen> createState() => _HubScreenState();
}

class _HubScreenState extends ConsumerState<HubScreen>
    with SingleTickerProviderStateMixin {
  EcosystemActor? _selectedActor;
  late final AnimationController _entryController;

  @override
  void initState() {
    super.initState();
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _entryController.dispose();
    super.dispose();
  }

  void _onActorTap(EcosystemActor actor) {
    HapticFeedback.lightImpact();
    setState(() => _selectedActor = actor);
    _showActorSheet(actor);
  }

  void _showActorSheet(EcosystemActor actor) {
    showModalBottomSheet(
      context: context,
      backgroundColor: SwasthioColors.surface02,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => _ActorDetailSheet(actor: actor),
    );
  }

  @override
  Widget build(BuildContext context) {
    final actors = ref.watch(ecosystemActorsProvider);
    final alertCount = actors.where((a) => a.hasAlert).length;

    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      body: Stack(
        children: [
          // ── Background radial gradient ──────────────────────────────────
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.0, -0.3),
                radius: 1.3,
                colors: [
                  SwasthioColors.gradientHubStart,
                  SwasthioColors.surfaceBase,
                ],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // ── Header ────────────────────────────────────────────────
                _HubHeader(alertCount: alertCount)
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: -0.1, end: 0),

                // ── Ecosystem Graph (takes majority of screen) ────────────
                Expanded(
                  flex: 5,
                  child: EcosystemGraph(onActorTap: _onActorTap)
                      .animate()
                      .fadeIn(delay: 200.ms, duration: 700.ms)
                      .scale(
                        begin: const Offset(0.92, 0.92),
                        end: const Offset(1, 1),
                        delay: 200.ms,
                        duration: 600.ms,
                        curve: Curves.easeOutCubic,
                      ),
                ),

                // ── Quick Health Summary ───────────────────────────────────
                _LatestReportCard()
                    .animate()
                    .fadeIn(delay: 550.ms, duration: 400.ms)
                    .slideY(begin: 0.1, end: 0),

                const SizedBox(height: SwasthioSpacing.s3),

                _HealthSummaryStrip()
                    .animate()
                    .fadeIn(delay: 600.ms, duration: 400.ms)
                    .slideY(begin: 0.1, end: 0),

                // ── Command Row ───────────────────────────────────────────
                _CommandRow()
                    .animate()
                    .fadeIn(delay: 700.ms, duration: 400.ms)
                    .slideY(begin: 0.1, end: 0),

                const SizedBox(height: SwasthioSpacing.s4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Header ───────────────────────────────────────────────────────────────────

class _HubHeader extends StatelessWidget {
  const _HubHeader({required this.alertCount});

  final int alertCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: SwasthioSpacing.screenH,
        vertical: SwasthioSpacing.s4,
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning',
                style: SwasthioTypography.bodySm.copyWith(
                  color: SwasthioColors.textTertiary,
                ),
              ),
              Text(
                'Your ecosystem',
                style: SwasthioTypography.headingLg.copyWith(
                  color: SwasthioColors.textPrimary,
                ),
              ),
            ],
          ),
          const Spacer(),

          // Alert badge
          if (alertCount > 0)
            Container(
              margin: const EdgeInsets.only(right: SwasthioSpacing.s3),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: SwasthioColors.accentCrimsonDim,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: SwasthioColors.accentCrimson.withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: SwasthioColors.accentCrimson,
                    size: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$alertCount alert${alertCount > 1 ? 's' : ''}',
                    style: SwasthioTypography.labelSm.copyWith(
                      color: SwasthioColors.accentCrimson,
                    ),
                  ),
                ],
              ),
            ).animate(onPlay: (c) => c.repeat(reverse: true)).shimmer(
                  delay: 2000.ms,
                  duration: 1200.ms,
                  color: SwasthioColors.accentCrimson.withOpacity(0.3),
                ),

          // Profile avatar
          GestureDetector(
            onTap: () => context.push(SwasthioRoutes.settings),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: SwasthioColors.accentPrimaryDim,
                shape: BoxShape.circle,
                border: Border.all(
                  color: SwasthioColors.accentPrimary.withOpacity(0.4),
                ),
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: SwasthioColors.accentPrimary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Latest Report Card ────────────────────────────────────────────────────────

class _LatestReportCard extends StatelessWidget {
  const _LatestReportCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: SwasthioSpacing.screenH),
      child: GestureDetector(
        onTap: () => context.push(SwasthioRoutes.vault),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: SwasthioColors.surface01,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: SwasthioColors.borderSubtle),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: SwasthioColors.accentPrimaryDim,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.description_outlined,
                  color: SwasthioColors.accentPrimary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Latest report',
                      style: SwasthioTypography.bodySm.copyWith(
                        color: SwasthioColors.textTertiary,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Complete Blood Count (CBC)',
                      style: SwasthioTypography.labelLg.copyWith(
                        color: SwasthioColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Ordered by Dr. Maya Patel · Mar 26, 2026',
                      style: SwasthioTypography.bodySm.copyWith(
                        color: SwasthioColors.textSecondary,
                        fontSize: 11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: SwasthioColors.accentVitalDim,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Normal',
                  style: SwasthioTypography.labelSm.copyWith(
                    color: SwasthioColors.accentVital,
                    fontSize: 11,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right_rounded,
                color: SwasthioColors.textTertiary,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Health Summary Strip ─────────────────────────────────────────────────────

class _HealthSummaryStrip extends StatelessWidget {
  const _HealthSummaryStrip();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: SwasthioSpacing.screenH),
        children: const [
          _StatChip(
            label: 'Next appointment',
            value: 'Tomorrow 10am',
            icon: Icons.calendar_today_outlined,
            color: SwasthioColors.accentPrimary,
          ),
          SizedBox(width: SwasthioSpacing.s2),
          _StatChip(
            label: 'Active meds',
            value: '4 medications',
            icon: Icons.medication_outlined,
            color: SwasthioColors.accentVital,
          ),
          SizedBox(width: SwasthioSpacing.s2),
          _StatChip(
            label: 'Last vitals',
            value: 'BP 118/76',
            icon: Icons.favorite_outline_rounded,
            color: SwasthioColors.accentCrimson,
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: SwasthioColors.surface01,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: SwasthioColors.borderSubtle),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: SwasthioTypography.bodySm.copyWith(
                  color: SwasthioColors.textTertiary,
                  fontSize: 10,
                ),
              ),
              Text(
                value,
                style: SwasthioTypography.labelLg.copyWith(
                  color: SwasthioColors.textPrimary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Command Row ───────────────────────────────────────────────────────────────

class _CommandRow extends StatelessWidget {
  const _CommandRow();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: SwasthioSpacing.screenH,
        vertical: SwasthioSpacing.s3,
      ),
      child: Row(
        children: [
          Expanded(
            child: _CommandButton(
              icon: Icons.timeline_outlined,
              label: 'Timeline',
              onTap: () => context.push(SwasthioRoutes.timeline),
            ),
          ),
          const SizedBox(width: SwasthioSpacing.s2),
          Expanded(
            child: _CommandButton(
              icon: Icons.medication_outlined,
              label: 'Medications',
              onTap: () => context.push(SwasthioRoutes.medications),
            ),
          ),
          const SizedBox(width: SwasthioSpacing.s2),
          Expanded(
            child: _CommandButton(
              icon: Icons.lock_outline_rounded,
              label: 'Vault',
              onTap: () => context.push(SwasthioRoutes.vault),
            ),
          ),
          const SizedBox(width: SwasthioSpacing.s2),
          // SOS — always red, always accessible
          GestureDetector(
            onTap: () {
              HapticFeedback.heavyImpact();
              context.push(SwasthioRoutes.sos);
            },
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: SwasthioColors.accentCrimsonDim,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: SwasthioColors.accentCrimson.withOpacity(0.4),
                ),
              ),
              child: const Icon(
                Icons.sos_rounded,
                color: SwasthioColors.accentCrimson,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CommandButton extends StatelessWidget {
  const _CommandButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: SwasthioColors.surface01,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: SwasthioColors.borderSubtle),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: SwasthioColors.textSecondary, size: 18),
            const SizedBox(height: 2),
            Text(
              label,
              style: SwasthioTypography.labelSm.copyWith(
                color: SwasthioColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Actor Detail Sheet ────────────────────────────────────────────────────────

class _ActorDetailSheet extends StatelessWidget {
  const _ActorDetailSheet({required this.actor});

  final EcosystemActor actor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(SwasthioSpacing.screenH),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: SwasthioColors.surface03,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _categoryIcon(actor.category),
                  color: _categoryColor(actor.category),
                  size: 24,
                ),
              ),
              const SizedBox(width: SwasthioSpacing.s4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      actor.name,
                      style: SwasthioTypography.headingMd
                          .copyWith(color: SwasthioColors.textPrimary),
                    ),
                    if (actor.institution != null)
                      Text(
                        actor.institution!,
                        style: SwasthioTypography.bodyMd
                            .copyWith(color: SwasthioColors.textSecondary),
                      ),
                  ],
                ),
              ),
              _ConsentBadge(granted: actor.consentGranted),
            ],
          ),

          const SizedBox(height: SwasthioSpacing.s6),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.message_outlined, size: 18),
                  label: const Text('Message'),
                ),
              ),
              const SizedBox(width: SwasthioSpacing.s3),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share_outlined, size: 18),
                  label: const Text('Share records'),
                ),
              ),
            ],
          ),

          const SizedBox(height: SwasthioSpacing.s8),
        ],
      ),
    );
  }

  IconData _categoryIcon(ActorCategory c) {
    switch (c) {
      case ActorCategory.provider:
        return Icons.medical_services_outlined;
      case ActorCategory.lab:
        return Icons.science_outlined;
      case ActorCategory.pharmacy:
        return Icons.medication_outlined;
      case ActorCategory.hospital:
        return Icons.local_hospital_outlined;
      case ActorCategory.caregiver:
        return Icons.favorite_outline_rounded;
      case ActorCategory.insurer:
        return Icons.shield_outlined;
      case ActorCategory.wellness:
        return Icons.self_improvement_outlined;
      case ActorCategory.emergency:
        return Icons.emergency_outlined;
      case ActorCategory.community:
        return Icons.group_outlined;
    }
  }

  Color _categoryColor(ActorCategory c) {
    switch (c) {
      case ActorCategory.provider:
        return SwasthioColors.accentPrimary;   // blue
      case ActorCategory.lab:
        return SwasthioColors.accentAmber;     // orange
      case ActorCategory.pharmacy:
        return SwasthioColors.accentViolet;    // purple
      case ActorCategory.hospital:
        return SwasthioColors.accentVital;     // green
      case ActorCategory.caregiver:
        return const Color(0xFFF472B6);        // pink
      case ActorCategory.insurer:
        return const Color(0xFF94A3B8);        // slate
      case ActorCategory.wellness:
        return const Color(0xFF34D399);        // emerald
      case ActorCategory.emergency:
        return SwasthioColors.accentCrimson;   // red
      case ActorCategory.community:
        return const Color(0xFF38BDF8);        // sky
    }
  }
}

class _ConsentBadge extends StatelessWidget {
  const _ConsentBadge({required this.granted});

  final bool granted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: granted
            ? SwasthioColors.accentVitalDim
            : SwasthioColors.surface03,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            granted ? Icons.lock_outline_rounded : Icons.lock_open_outlined,
            size: 12,
            color: granted
                ? SwasthioColors.accentVital
                : SwasthioColors.textTertiary,
          ),
          const SizedBox(width: 4),
          Text(
            granted ? 'Access granted' : 'No access',
            style: SwasthioTypography.labelSm.copyWith(
              color: granted
                  ? SwasthioColors.accentVital
                  : SwasthioColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
