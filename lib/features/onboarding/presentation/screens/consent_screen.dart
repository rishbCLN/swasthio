import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';

/// A5 — Consent Framework
/// Modular, toggleable consent items — NOT a wall of text.
class ConsentScreen extends StatefulWidget {
  const ConsentScreen({super.key});

  @override
  State<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends State<ConsentScreen> {
  final Map<String, bool> _consents = {
    'data_storage': true,
    'care_sharing': false,
    'analytics': false,
    'emergency_access': true,
    'labs_integration': false,
  };

  String? _expanded;

  bool get _canContinue =>
      _consents['data_storage'] == true &&
      _consents['emergency_access'] == true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => context.go(SwasthioRoutes.biometricSetup),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: SwasthioSpacing.screenH,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: SwasthioSpacing.s6),
                  Text(
                    'Your data,\nyour rules',
                    style: SwasthioTypography.displayMd.copyWith(
                      color: SwasthioColors.textPrimary,
                    ),
                  ).animate().fadeIn(duration: 400.ms),
                  const SizedBox(height: SwasthioSpacing.s2),
                  Text(
                    'Control exactly what Swasthio can do\nwith your health information.',
                    style: SwasthioTypography.bodyMd.copyWith(
                      color: SwasthioColors.textSecondary,
                    ),
                  ).animate().fadeIn(delay: 150.ms),
                  const SizedBox(height: SwasthioSpacing.s6),
                ],
              ),
            ),

            // ── Consent Items ──────────────────────────────────────────────
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: SwasthioSpacing.screenH,
                ),
                children: [
                  _ConsentItem(
                    id: 'data_storage',
                    title: 'Secure data storage',
                    description:
                        'Your health records are encrypted and stored on our HIPAA-compliant infrastructure. Required for app functionality.',
                    isRequired: true,
                    isEnabled: _consents['data_storage']!,
                    isExpanded: _expanded == 'data_storage',
                    delay: 200,
                    onToggle: (_) {}, // Required — cannot toggle off
                    onExpand: () => setState(() {
                      _expanded =
                          _expanded == 'data_storage' ? null : 'data_storage';
                    }),
                  ),
                  const SizedBox(height: SwasthioSpacing.s3),
                  _ConsentItem(
                    id: 'emergency_access',
                    title: 'Emergency information access',
                    description:
                        'Your critical health data (blood type, allergies, medications) is accessible to emergency responders via your emergency card. No login required in emergencies.',
                    isRequired: true,
                    isEnabled: _consents['emergency_access']!,
                    isExpanded: _expanded == 'emergency_access',
                    delay: 280,
                    onToggle: (_) {},
                    onExpand: () => setState(() {
                      _expanded = _expanded == 'emergency_access'
                          ? null
                          : 'emergency_access';
                    }),
                  ),
                  const SizedBox(height: SwasthioSpacing.s6),
                  Padding(
                    padding:
                        const EdgeInsets.only(bottom: SwasthioSpacing.s2),
                    child: Text(
                      'RECOMMENDED',
                      style: SwasthioTypography.labelSm.copyWith(
                        color: SwasthioColors.textTertiary,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  _ConsentItem(
                    id: 'care_sharing',
                    title: 'Share records with care team',
                    description:
                        'Allow your connected doctors and providers to access the records you explicitly share with them.',
                    isRequired: false,
                    isEnabled: _consents['care_sharing']!,
                    isExpanded: _expanded == 'care_sharing',
                    delay: 360,
                    onToggle: (val) =>
                        setState(() => _consents['care_sharing'] = val),
                    onExpand: () => setState(() {
                      _expanded =
                          _expanded == 'care_sharing' ? null : 'care_sharing';
                    }),
                  ),
                  const SizedBox(height: SwasthioSpacing.s3),
                  _ConsentItem(
                    id: 'labs_integration',
                    title: 'Lab & diagnostics integration',
                    description:
                        'Automatically pull lab results from connected diagnostic centers into your timeline.',
                    isRequired: false,
                    isEnabled: _consents['labs_integration']!,
                    isExpanded: _expanded == 'labs_integration',
                    delay: 440,
                    onToggle: (val) =>
                        setState(() => _consents['labs_integration'] = val),
                    onExpand: () => setState(() {
                      _expanded = _expanded == 'labs_integration'
                          ? null
                          : 'labs_integration';
                    }),
                  ),
                  const SizedBox(height: SwasthioSpacing.s3),
                  _ConsentItem(
                    id: 'analytics',
                    title: 'Anonymous usage analytics',
                    description:
                        'Help improve Swasthio by sharing anonymized, aggregated usage patterns. No personal health data is included.',
                    isRequired: false,
                    isEnabled: _consents['analytics']!,
                    isExpanded: _expanded == 'analytics',
                    delay: 520,
                    onToggle: (val) =>
                        setState(() => _consents['analytics'] = val),
                    onExpand: () => setState(() {
                      _expanded =
                          _expanded == 'analytics' ? null : 'analytics';
                    }),
                  ),
                  const SizedBox(height: SwasthioSpacing.s12),
                ],
              ),
            ),

            // ── Continue ───────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(SwasthioSpacing.screenH),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _canContinue
                          ? () {
                              HapticFeedback.mediumImpact();
                              context.go(SwasthioRoutes.healthProfile);
                            }
                          : null,
                      child: const Text('Agree & continue'),
                    ),
                  ),
                  const SizedBox(height: SwasthioSpacing.s2),
                  Text(
                    'You can change these any time in Settings → Privacy',
                    textAlign: TextAlign.center,
                    style: SwasthioTypography.bodySm.copyWith(
                      color: SwasthioColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConsentItem extends StatelessWidget {
  const _ConsentItem({
    required this.id,
    required this.title,
    required this.description,
    required this.isRequired,
    required this.isEnabled,
    required this.isExpanded,
    required this.delay,
    required this.onToggle,
    required this.onExpand,
  });

  final String id;
  final String title;
  final String description;
  final bool isRequired;
  final bool isEnabled;
  final bool isExpanded;
  final int delay;
  final ValueChanged<bool> onToggle;
  final VoidCallback onExpand;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: SwasthioColors.surface01,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isEnabled
              ? SwasthioColors.accentPrimaryDim
              : SwasthioColors.borderSubtle,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: onExpand,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(SwasthioSpacing.s4),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              title,
                              style: SwasthioTypography.headingSm.copyWith(
                                color: SwasthioColors.textPrimary,
                              ),
                            ),
                            if (isRequired) ...[
                              const SizedBox(width: SwasthioSpacing.s2),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: SwasthioColors.accentAmberDim,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'Required',
                                  style: SwasthioTypography.labelSm
                                      .copyWith(
                                    color: SwasthioColors.accentAmber,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: isEnabled,
                    onChanged: isRequired ? null : onToggle,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.only(
                left: SwasthioSpacing.s4,
                right: SwasthioSpacing.s4,
                bottom: SwasthioSpacing.s4,
              ),
              child: Text(
                description,
                style: SwasthioTypography.bodyMd.copyWith(
                  color: SwasthioColors.textSecondary,
                ),
              ),
            ).animate().fadeIn(duration: 200.ms),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: delay), duration: 400.ms)
        .slideY(begin: 0.05, end: 0);
  }
}
