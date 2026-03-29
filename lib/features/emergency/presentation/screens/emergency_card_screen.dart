import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';

/// E1 — Emergency Card Screen
/// No-auth, high-contrast emergency information. Accessible without biometric lock.
/// Designed to be readable at a glance by first responders.
class EmergencyCardScreen extends StatelessWidget {
  const EmergencyCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Force status bar to dark icons for high-contrast readability
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0D0000), // Deepest crimson-black
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: _EmergencyHeader()
                  .animate()
                  .fadeIn(duration: 400.ms),
            ),

            // ── Critical Info Sections ─────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                  horizontal: SwasthioSpacing.screenH),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _EmergencySection(
                    label: 'BLOOD TYPE',
                    value: 'A+',
                    icon: Icons.water_drop_rounded,
                    color: SwasthioColors.accentCrimson,
                    index: 0,
                    isCritical: true,
                  ),
                  const SizedBox(height: SwasthioSpacing.s4),
                  _EmergencySection(
                    label: 'KNOWN ALLERGIES',
                    value: 'Penicillin, Sulfa drugs',
                    icon: Icons.warning_rounded,
                    color: SwasthioColors.accentAmber,
                    index: 1,
                    isCritical: true,
                  ),
                  const SizedBox(height: SwasthioSpacing.s4),
                  _EmergencySection(
                    label: 'CURRENT MEDICATIONS',
                    value: 'Metformin 500mg (2×)\nLosartan 50mg (1×)\nVitamin D3 2000 IU (1×)',
                    icon: Icons.medication_rounded,
                    color: SwasthioColors.accentVital,
                    index: 2,
                    isCritical: false,
                  ),
                  const SizedBox(height: SwasthioSpacing.s4),
                  _EmergencySection(
                    label: 'CONDITIONS',
                    value: 'Type 2 Diabetes\nHypertension',
                    icon: Icons.health_and_safety_outlined,
                    color: SwasthioColors.accentViolet,
                    index: 3,
                    isCritical: false,
                  ),
                  const SizedBox(height: SwasthioSpacing.s6),
                  _EmergencyContacts().animate().fadeIn(
                    delay: 500.ms,
                    duration: 400.ms,
                  ),
                  const SizedBox(height: SwasthioSpacing.s4),
                  _OrgansRow().animate().fadeIn(
                    delay: 600.ms,
                    duration: 400.ms,
                  ),
                  const SizedBox(height: SwasthioSpacing.s6),
                  _Disclaimer().animate().fadeIn(delay: 700.ms),
                  const SizedBox(height: SwasthioSpacing.s8),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Header ────────────────────────────────────────────────────────────────────

class _EmergencyHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        SwasthioSpacing.screenH,
        SwasthioSpacing.s5,
        SwasthioSpacing.screenH,
        SwasthioSpacing.s6,
      ),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0x33FF4D6A),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: SwasthioColors.accentCrimson.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: SwasthioColors.accentCrimson.withOpacity(0.4)),
                ),
                child: const Icon(
                  Icons.emergency_share_rounded,
                  color: SwasthioColors.accentCrimson,
                  size: 24,
                ),
              ),
              const SizedBox(width: SwasthioSpacing.s3),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'EMERGENCY CARD',
                    style: SwasthioTypography.labelLg.copyWith(
                      color: SwasthioColors.accentCrimson,
                      letterSpacing: 2.5,
                      fontSize: 11,
                    ),
                  ),
                  Text(
                    'Swasthio',
                    style: SwasthioTypography.headingSm.copyWith(
                      color: const Color(0xAAFFFFFF),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: SwasthioSpacing.s5),

          // Patient identity
          Text(
            'Arav Mehta',
            style: SwasthioTypography.displayMd.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              _InfoTag(label: 'M  •  32 yrs'),
              const SizedBox(width: SwasthioSpacing.s2),
              _InfoTag(label: '68 kg'),
              const SizedBox(width: SwasthioSpacing.s2),
              _InfoTag(label: 'Hindu'),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoTag extends StatelessWidget {
  const _InfoTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: SwasthioTypography.bodyMd.copyWith(
          color: Colors.white.withOpacity(0.7),
          fontSize: 13,
        ),
      ),
    );
  }
}

// ── Emergency Section ─────────────────────────────────────────────────────────

class _EmergencySection extends StatelessWidget {
  const _EmergencySection({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.index,
    required this.isCritical,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final int index;
  final bool isCritical;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SwasthioSpacing.s5),
      decoration: BoxDecoration(
        color: isCritical ? color.withOpacity(0.07) : Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCritical
              ? color.withOpacity(0.35)
              : Colors.white.withOpacity(0.08),
          width: isCritical ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: SwasthioSpacing.s2),
              Text(
                label,
                style: SwasthioTypography.labelSm.copyWith(
                  color: color,
                  letterSpacing: 1.8,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const SizedBox(height: SwasthioSpacing.s3),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Sora',
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: Colors.white,
              height: 1.5,
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: 150 + index * 80),
          duration: 350.ms,
        )
        .slideY(begin: 0.04, end: 0, curve: Curves.easeOutCubic);
  }
}

// ── Emergency Contacts ────────────────────────────────────────────────────────

class _EmergencyContacts extends StatelessWidget {
  const _EmergencyContacts();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SwasthioSpacing.s4),
      decoration: BoxDecoration(
        color: SwasthioColors.accentVital.withOpacity(0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: SwasthioColors.accentVital.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'EMERGENCY CONTACTS',
            style: SwasthioTypography.labelSm.copyWith(
              color: SwasthioColors.accentVital,
              letterSpacing: 2,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: SwasthioSpacing.s3),
          _ContactRow(
            name: 'Anita Mehta (Wife)',
            phone: '+91 98765 43210',
          ),
          const SizedBox(height: SwasthioSpacing.s2),
          _ContactRow(
            name: 'Dr. Priya Sharma (Primary)',
            phone: '+91 99001 12345',
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.name, required this.phone});

  final String name;
  final String phone;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: SwasthioTypography.bodyMd
                    .copyWith(color: Colors.white, fontSize: 14),
              ),
              Text(
                phone,
                style: const TextStyle(
                  fontFamily: 'JetBrainsMono',
                  fontSize: 13,
                  color: SwasthioColors.accentVital,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: SwasthioColors.accentVital.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.phone_rounded,
                color: SwasthioColors.accentVital, size: 16),
          ),
        ),
      ],
    );
  }
}

// ── Organs / Donor Status ─────────────────────────────────────────────────────

class _OrgansRow extends StatelessWidget {
  const _OrgansRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _OrganChip(label: 'Organ Donor', isYes: true),
        const SizedBox(width: SwasthioSpacing.s2),
        _OrganChip(label: 'DNR Order', isYes: false),
      ],
    );
  }
}

class _OrganChip extends StatelessWidget {
  const _OrganChip({required this.label, required this.isYes});

  final String label;
  final bool isYes;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: (isYes ? SwasthioColors.accentVital : SwasthioColors.accentCrimson)
            .withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: (isYes ? SwasthioColors.accentVital : SwasthioColors.accentCrimson)
              .withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isYes ? Icons.check_rounded : Icons.close_rounded,
            color: isYes
                ? SwasthioColors.accentVital
                : SwasthioColors.accentCrimson,
            size: 14,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: SwasthioTypography.labelSm.copyWith(
              color: isYes
                  ? SwasthioColors.accentVital
                  : SwasthioColors.accentCrimson,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Disclaimer ────────────────────────────────────────────────────────────────

class _Disclaimer extends StatelessWidget {
  const _Disclaimer();

  @override
  Widget build(BuildContext context) {
    return Text(
      'This card contains medical information provided by the patient. '
      'Verify with healthcare providers before administering treatment.',
      style: SwasthioTypography.bodySm.copyWith(
        color: Colors.white.withOpacity(0.3),
        fontSize: 11,
      ),
    );
  }
}
