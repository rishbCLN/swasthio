import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';

enum _UserIntent { patient, caregiver, provider }

/// A2 — Intent Selection
/// Role identification. Large, clear tap targets.
class IntentSelectionScreen extends StatefulWidget {
  const IntentSelectionScreen({super.key});

  @override
  State<IntentSelectionScreen> createState() => _IntentSelectionScreenState();
}

class _IntentSelectionScreenState extends State<IntentSelectionScreen> {
  _UserIntent? _selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: SwasthioSpacing.screenH,
            vertical: SwasthioSpacing.s8,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: SwasthioSpacing.s8),

              Text(
                'Who are you\nbeing cared for?',
                style: SwasthioTypography.displayMd.copyWith(
                  color: SwasthioColors.textPrimary,
                ),
              )
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: 0.1, end: 0, curve: Curves.easeOutCubic),

              const SizedBox(height: SwasthioSpacing.s2),

              Text(
                'This helps us personalize your\necosystem experience.',
                style: SwasthioTypography.bodyMd.copyWith(
                  color: SwasthioColors.textSecondary,
                ),
              ).animate().fadeIn(delay: 150.ms, duration: 400.ms),

              const SizedBox(height: SwasthioSpacing.s8),

              // ── Intent Cards ────────────────────────────────────────────
              _IntentCard(
                intent: _UserIntent.patient,
                title: 'I am the patient',
                subtitle: 'Building and managing my own health ecosystem',
                icon: Icons.person_outline_rounded,
                accentColor: SwasthioColors.accentPrimary,
                delay: 200,
                isSelected: _selected == _UserIntent.patient,
                onTap: () => setState(() => _selected = _UserIntent.patient),
              ),

              const SizedBox(height: SwasthioSpacing.s3),

              _IntentCard(
                intent: _UserIntent.caregiver,
                title: 'I\'m a caregiver',
                subtitle: "Managing health for someone in my care",
                icon: Icons.favorite_outline_rounded,
                accentColor: SwasthioColors.accentViolet,
                delay: 300,
                isSelected: _selected == _UserIntent.caregiver,
                onTap: () => setState(() => _selected = _UserIntent.caregiver),
              ),

              const SizedBox(height: SwasthioSpacing.s3),

              _IntentCard(
                intent: _UserIntent.provider,
                title: 'I\'m a healthcare provider',
                subtitle: 'Joining a patient\'s ecosystem as a care actor',
                icon: Icons.medical_services_outlined,
                accentColor: SwasthioColors.accentAmber,
                delay: 400,
                isSelected: _selected == _UserIntent.provider,
                onTap: () => setState(() => _selected = _UserIntent.provider),
              ),

              const Spacer(),

              // ── Continue Button ─────────────────────────────────────────
              AnimatedOpacity(
                opacity: _selected != null ? 1.0 : 0.35,
                duration: const Duration(milliseconds: 200),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _selected != null
                        ? () => context.go(SwasthioRoutes.phoneVerification)
                        : null,
                    child: const Text('Continue'),
                  ),
                ),
              ),

              const SizedBox(height: SwasthioSpacing.s6),
            ],
          ),
        ),
      ),
    );
  }
}

class _IntentCard extends StatelessWidget {
  const _IntentCard({
    required this.intent,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.delay,
    required this.isSelected,
    required this.onTap,
  });

  final _UserIntent intent;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final int delay;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(SwasthioSpacing.s4),
        decoration: BoxDecoration(
          color: isSelected
              ? accentColor.withOpacity(0.08)
              : SwasthioColors.surface01,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? accentColor.withOpacity(0.6)
                : SwasthioColors.borderDefault,
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: accentColor.withOpacity(0.12),
                    blurRadius: 16,
                    spreadRadius: 0,
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            // Icon container
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? accentColor.withOpacity(0.15)
                    : SwasthioColors.surface02,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected ? accentColor : SwasthioColors.textSecondary,
                size: 24,
              ),
            ),

            const SizedBox(width: SwasthioSpacing.s4),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: SwasthioTypography.headingSm.copyWith(
                      color: isSelected
                          ? SwasthioColors.textPrimary
                          : SwasthioColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: SwasthioTypography.bodySm.copyWith(
                      color: SwasthioColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Selection indicator
            AnimatedOpacity(
              opacity: isSelected ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 150),
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: accentColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.black,
                  size: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: delay), duration: 400.ms)
        .slideY(begin: 0.1, end: 0, curve: Curves.easeOutCubic);
  }
}
