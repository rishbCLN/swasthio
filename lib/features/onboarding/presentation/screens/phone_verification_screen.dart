import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';

/// A3 — Phone Verification
/// Phone as primary identity anchor. 6-digit OTP flow.
class PhoneVerificationScreen extends StatefulWidget {
  const PhoneVerificationScreen({super.key});

  @override
  State<PhoneVerificationScreen> createState() =>
      _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState extends State<PhoneVerificationScreen> {
  final _phoneController = TextEditingController();
  final _otpControllers = List.generate(6, (_) => TextEditingController());
  final _otpFocusNodes = List.generate(6, (_) => FocusNode());

  bool _otpSent = false;
  bool _loading = false;
  int _resendCountdown = 0;
  String _errorMessage = '';

  @override
  void dispose() {
    _phoneController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  Future<void> _sendOtp() async {
    if (_phoneController.text.length < 10) return;

    setState(() {
      _loading = true;
      _errorMessage = '';
    });

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 1200));

    if (!mounted) return;

    setState(() {
      _loading = false;
      _otpSent = true;
      _resendCountdown = 30;
    });

    _startResendTimer();
    _otpFocusNodes[0].requestFocus();
    HapticFeedback.lightImpact();
  }

  void _startResendTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() => _resendCountdown--);
      return _resendCountdown > 0;
    });
  }

  Future<void> _verifyOtp() async {
    final otp = _otpControllers.map((c) => c.text).join();
    if (otp.length < 6) return;

    setState(() {
      _loading = true;
      _errorMessage = '';
    });

    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    setState(() => _loading = false);

    // Simulate successful OTP (in prod: validate via API)
    HapticFeedback.mediumImpact();
    context.go(SwasthioRoutes.biometricSetup);
  }

  void _onOtpDigitChanged(int index, String value) {
    if (value.isNotEmpty && index < 5) {
      _otpFocusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _otpFocusNodes[index - 1].requestFocus();
    }

    // Auto-verify when all 6 digits entered
    final otp = _otpControllers.map((c) => c.text).join();
    if (otp.length == 6) _verifyOtp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SwasthioColors.surfaceBase,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => context.go(SwasthioRoutes.intentSelection),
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
              const SizedBox(height: SwasthioSpacing.s6),

              Text(
                _otpSent ? 'Enter your code' : 'Your phone number',
                style: SwasthioTypography.displayMd.copyWith(
                  color: SwasthioColors.textPrimary,
                ),
              ).animate(key: ValueKey(_otpSent)).fadeIn(duration: 300.ms),

              const SizedBox(height: SwasthioSpacing.s2),

              Text(
                _otpSent
                    ? 'We sent a 6-digit code to +91 ${_phoneController.text}'
                    : 'We\'ll send a one-time verification code.',
                style: SwasthioTypography.bodyMd.copyWith(
                  color: SwasthioColors.textSecondary,
                ),
              ).animate(key: ValueKey('sub_$_otpSent')).fadeIn(duration: 300.ms),

              const SizedBox(height: SwasthioSpacing.s8),

              if (!_otpSent) ...[
                // ── Phone Input ──────────────────────────────────────────
                _PhoneInputField(controller: _phoneController),

                const SizedBox(height: SwasthioSpacing.s4),

                if (_errorMessage.isNotEmpty)
                  Text(
                    _errorMessage,
                    style: SwasthioTypography.bodySm.copyWith(
                      color: SwasthioColors.accentCrimson,
                    ),
                  ),

                const SizedBox(height: SwasthioSpacing.s4),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _sendOtp,
                    child: _loading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: SwasthioColors.textInverse,
                            ),
                          )
                        : const Text('Send code'),
                  ),
                ),
              ] else ...[
                // ── OTP Input ─────────────────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, (i) {
                    return _OtpDigitField(
                      controller: _otpControllers[i],
                      focusNode: _otpFocusNodes[i],
                      onChanged: (v) => _onOtpDigitChanged(i, v),
                    );
                  }),
                ).animate().fadeIn(duration: 400.ms).slideY(
                      begin: 0.1,
                      end: 0,
                      curve: Curves.easeOutCubic,
                    ),

                const SizedBox(height: SwasthioSpacing.s6),

                // Resend / loading
                if (_loading)
                  const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: SwasthioColors.accentPrimary,
                    ),
                  )
                else
                  Center(
                    child: TextButton(
                      onPressed: _resendCountdown == 0 ? _sendOtp : null,
                      child: Text(
                        _resendCountdown > 0
                            ? 'Resend in ${_resendCountdown}s'
                            : 'Resend code',
                        style: SwasthioTypography.bodyMd.copyWith(
                          color: _resendCountdown > 0
                              ? SwasthioColors.textTertiary
                              : SwasthioColors.accentPrimary,
                        ),
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PhoneInputField extends StatelessWidget {
  const _PhoneInputField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Country code
        Container(
          width: 72,
          height: 56,
          decoration: BoxDecoration(
            color: SwasthioColors.surface02,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: SwasthioColors.borderDefault),
          ),
          child: Center(
            child: Text(
              '+91',
              style: SwasthioTypography.bodyLg.copyWith(
                color: SwasthioColors.textPrimary,
              ),
            ),
          ),
        ),

        const SizedBox(width: SwasthioSpacing.s2),

        Expanded(
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            style: SwasthioTypography.bodyLg.copyWith(
              color: SwasthioColors.textPrimary,
            ),
            decoration: const InputDecoration(
              hintText: 'Phone number',
            ),
          ),
        ),
      ],
    );
  }
}

class _OtpDigitField extends StatelessWidget {
  const _OtpDigitField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 46,
      height: 56,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: onChanged,
        style: SwasthioTypography.headingLg.copyWith(
          color: SwasthioColors.textPrimary,
        ),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: SwasthioColors.surface02,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide:
                const BorderSide(color: SwasthioColors.borderDefault),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: SwasthioColors.accentPrimary,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
