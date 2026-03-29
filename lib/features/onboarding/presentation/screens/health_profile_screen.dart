import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';

/// A6 — Health Profile Creation
class HealthProfileScreen extends StatefulWidget {
  const HealthProfileScreen({super.key});

  @override
  State<HealthProfileScreen> createState() => _HealthProfileScreenState();
}

class _HealthProfileScreenState extends State<HealthProfileScreen> {
  final _nameController = TextEditingController();
  final _dobController = TextEditingController();
  String? _selectedBloodType;
  final List<String> _selectedConditions = [];
  final List<String> _selectedAllergies = [];

  final _bloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-', 'Unknown'];
  final _commonConditions = [
    'Type 2 Diabetes', 'Hypertension', 'Asthma', 'Hypothyroidism',
    'High Cholesterol', 'GERD', 'Anxiety', 'Depression',
    'Arthritis', 'Migraine', 'PCOS',
  ];
  final _commonAllergies = [
    'Penicillin', 'Sulfa drugs', 'NSAIDs', 'Aspirin',
    'Latex', 'Pollen', 'Dust mites', 'Shellfish',
    'Tree nuts', 'Eggs', 'Milk',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => context.go(SwasthioRoutes.consent),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: SwasthioSpacing.screenH),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: SwasthioSpacing.s6),
                  Text(
                    'Build your\nhealth profile',
                    style: SwasthioTypography.displayMd
                        .copyWith(color: SwasthioColors.textPrimary),
                  ).animate().fadeIn(duration: 400.ms),
                  const SizedBox(height: SwasthioSpacing.s2),
                  Text(
                    'This forms the core of your health node.',
                    style: SwasthioTypography.bodyMd
                        .copyWith(color: SwasthioColors.textSecondary),
                  ).animate().fadeIn(delay: 150.ms),
                  const SizedBox(height: SwasthioSpacing.s6),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                    horizontal: SwasthioSpacing.screenH),
                children: [
                  // ── Name ─────────────────────────────────────────────────
                  _SectionLabel(label: 'FULL NAME'),
                  const SizedBox(height: SwasthioSpacing.s2),
                  TextField(
                    controller: _nameController,
                    style: SwasthioTypography.bodyLg
                        .copyWith(color: SwasthioColors.textPrimary),
                    decoration: const InputDecoration(hintText: 'Your name'),
                  ).animate().fadeIn(delay: 200.ms, duration: 400.ms),

                  const SizedBox(height: SwasthioSpacing.s6),

                  // ── Blood Type ───────────────────────────────────────────
                  _SectionLabel(label: 'BLOOD TYPE'),
                  const SizedBox(height: SwasthioSpacing.s2),
                  Wrap(
                    spacing: SwasthioSpacing.s2,
                    runSpacing: SwasthioSpacing.s2,
                    children: _bloodTypes.map((bt) {
                      final selected = _selectedBloodType == bt;
                      return GestureDetector(
                        onTap: () =>
                            setState(() => _selectedBloodType = bt),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: selected
                                ? SwasthioColors.accentPrimaryDim
                                : SwasthioColors.surface02,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: selected
                                  ? SwasthioColors.accentPrimary
                                      .withOpacity(0.6)
                                  : SwasthioColors.borderDefault,
                            ),
                          ),
                          child: Text(
                            bt,
                            style: SwasthioTypography.labelLg.copyWith(
                              color: selected
                                  ? SwasthioColors.accentPrimary
                                  : SwasthioColors.textSecondary,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ).animate().fadeIn(delay: 300.ms, duration: 400.ms),

                  const SizedBox(height: SwasthioSpacing.s6),

                  // ── Conditions ───────────────────────────────────────────
                  _SectionLabel(label: 'KNOWN CONDITIONS'),
                  const SizedBox(height: SwasthioSpacing.s1),
                  Text(
                    'Select all that apply',
                    style: SwasthioTypography.bodySm
                        .copyWith(color: SwasthioColors.textTertiary),
                  ),
                  const SizedBox(height: SwasthioSpacing.s2),
                  _ChipSelector(
                    items: _commonConditions,
                    selected: _selectedConditions,
                    accentColor: SwasthioColors.accentPrimary,
                    onTap: (item) {
                      setState(() {
                        if (_selectedConditions.contains(item)) {
                          _selectedConditions.remove(item);
                        } else {
                          _selectedConditions.add(item);
                        }
                      });
                    },
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: SwasthioSpacing.s6),

                  // ── Allergies ────────────────────────────────────────────
                  _SectionLabel(label: 'KNOWN ALLERGIES'),
                  const SizedBox(height: SwasthioSpacing.s1),
                  Text(
                    'Critical for emergency card',
                    style: SwasthioTypography.bodySm.copyWith(
                      color: SwasthioColors.accentCrimson.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: SwasthioSpacing.s2),
                  _ChipSelector(
                    items: _commonAllergies,
                    selected: _selectedAllergies,
                    accentColor: SwasthioColors.accentCrimson,
                    onTap: (item) {
                      setState(() {
                        if (_selectedAllergies.contains(item)) {
                          _selectedAllergies.remove(item);
                        } else {
                          _selectedAllergies.add(item);
                        }
                      });
                    },
                  ).animate().fadeIn(delay: 500.ms),

                  const SizedBox(height: SwasthioSpacing.s12),
                ],
              ),
            ),

            // ── CTA ────────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(SwasthioSpacing.screenH),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>
                      context.go(SwasthioRoutes.onboardingComplete),
                  child: const Text('Create my health profile'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: SwasthioTypography.labelSm.copyWith(
        color: SwasthioColors.textTertiary,
        letterSpacing: 1.2,
      ),
    );
  }
}

class _ChipSelector extends StatelessWidget {
  const _ChipSelector({
    required this.items,
    required this.selected,
    required this.accentColor,
    required this.onTap,
  });

  final List<String> items;
  final List<String> selected;
  final Color accentColor;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: SwasthioSpacing.s2,
      runSpacing: SwasthioSpacing.s2,
      children: items.map((item) {
        final isSelected = selected.contains(item);
        return GestureDetector(
          onTap: () => onTap(item),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: isSelected
                  ? accentColor.withOpacity(0.12)
                  : SwasthioColors.surface02,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected
                    ? accentColor.withOpacity(0.5)
                    : SwasthioColors.borderDefault,
              ),
            ),
            child: Text(
              item,
              style: SwasthioTypography.labelLg.copyWith(
                color: isSelected ? accentColor : SwasthioColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
