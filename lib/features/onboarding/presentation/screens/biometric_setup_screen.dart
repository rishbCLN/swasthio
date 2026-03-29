import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';

/// A4 — Biometric & Security Setup
class BiometricSetupScreen extends StatefulWidget {
  const BiometricSetupScreen({super.key});

  @override
  State<BiometricSetupScreen> createState() => _BiometricSetupScreenState();
}

class _BiometricSetupScreenState extends State<BiometricSetupScreen>
    with SingleTickerProviderStateMixin {
  bool _enrolled = false;
  late final AnimationController _lockController;

  @override
  void initState() {
    super.initState();
    _lockController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  @override
  void dispose() {
    _lockController.dispose();
    super.dispose();
  }

  Future<void> _enableBiometric() async {
    HapticFeedback.heavyImpact();
    await _lockController.forward();
    setState(() => _enrolled = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => context.go(SwasthioRoutes.phoneVerification),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: SwasthioSpacing.screenH,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: SwasthioSpacing.s8),

              Text(
                'Secure your\necosystem',
                style: SwasthioTypography.displayMd.copyWith(
                  color: SwasthioColors.textPrimary,
                ),
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: SwasthioSpacing.s2),

              Text(
                'Biometric authentication keeps your\nhealth data exclusively yours.',
                style: SwasthioTypography.bodyMd.copyWith(
                  color: SwasthioColors.textSecondary,
                ),
              ).animate().fadeIn(delay: 150.ms, duration: 400.ms),

              const SizedBox(height: SwasthioSpacing.s12),

              // Biometric Icon
              Center(
                child: AnimatedBuilder(
                  animation: _lockController,
                  builder: (context, _) {
                    return Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        color: _enrolled
                            ? SwasthioColors.accentVital.withOpacity(0.12)
                            : SwasthioColors.surface02,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _enrolled
                              ? SwasthioColors.accentVital.withOpacity(0.6)
                              : SwasthioColors.borderDefault,
                          width: 1.5,
                        ),
                        boxShadow: _enrolled
                            ? [
                                BoxShadow(
                                  color: SwasthioColors.accentVital
                                      .withOpacity(0.2),
                                  blurRadius: 24,
                                )
                              ]
                            : null,
                      ),
                      child: Icon(
                        _enrolled
                            ? Icons.lock_outline_rounded
                            : Icons.fingerprint_rounded,
                        size: 44,
                        color: _enrolled
                            ? SwasthioColors.accentVital
                            : SwasthioColors.accentPrimary,
                      ),
                    );
                  },
                ),
              )
                  .animate()
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1, 1),
                    duration: 500.ms,
                    curve: Curves.easeOutBack,
                  )
                  .fadeIn(duration: 400.ms),

              const SizedBox(height: SwasthioSpacing.s4),

              if (_enrolled)
                Center(
                  child: Text(
                    'Biometric enabled',
                    style: SwasthioTypography.headingSm.copyWith(
                      color: SwasthioColors.accentVital,
                    ),
                  ),
                ).animate().fadeIn(duration: 300.ms),

              const Spacer(),

              if (!_enrolled)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _enableBiometric,
                    icon: const Icon(Icons.fingerprint_rounded),
                    label: const Text('Enable Face ID / Fingerprint'),
                  ),
                ).animate().fadeIn(delay: 400.ms, duration: 400.ms),

              const SizedBox(height: SwasthioSpacing.s3),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => context.go(SwasthioRoutes.consent),
                  child: Text(_enrolled ? 'Continue' : 'Skip for now'),
                ),
              ).animate().fadeIn(delay: 500.ms, duration: 400.ms),

              const SizedBox(height: SwasthioSpacing.s6),
            ],
          ),
        ),
      ),
    );
  }
}
