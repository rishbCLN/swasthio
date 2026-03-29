import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/design/tokens/motion.dart';
import '../../../../core/routing/routes.dart';

/// G1 — Settings Screen
/// Master settings with grouped sections: Account, Privacy, Notifications,
/// Integrations, About. Consistent with the Orbital Dark design language.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
          'Settings',
          style: SwasthioTypography.headingMd
              .copyWith(color: SwasthioColors.textPrimary),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: SwasthioSpacing.screenH,
          vertical: SwasthioSpacing.s4,
        ),
        children: [
          // ── Profile Tile ─────────────────────────────────────────────
          _ProfileTile()
              .animate()
              .fadeIn(duration: 350.ms)
              .slideY(begin: -0.03),

          const SizedBox(height: SwasthioSpacing.s6),

          // ── Account ──────────────────────────────────────────────────
          _SettingsGroup(
            label: 'Account',
            delay: 0,
            items: [
              _SettingItem(
                icon: Icons.person_outline_rounded,
                label: 'Personal Information',
                onTap: () {},
              ),
              _SettingItem(
                icon: Icons.phone_outlined,
                label: 'Phone & Email',
                onTap: () {},
                value: '+91 98765 43210',
              ),
              _SettingItem(
                icon: Icons.language_rounded,
                label: 'Language',
                onTap: () {},
                value: 'English',
              ),
            ],
          ),

          const SizedBox(height: SwasthioSpacing.s5),

          // ── Privacy & Security ────────────────────────────────────────
          _SettingsGroup(
            label: 'Privacy & Security',
            delay: 80,
            items: [
              _SettingItem(
                icon: Icons.fingerprint_rounded,
                label: 'Biometric Lock',
                onTap: () {},
                trailing: _SettingToggle(value: true, onChanged: (_) {}),
              ),
              _SettingItem(
                icon: Icons.lock_clock_outlined,
                label: 'Auto-lock after',
                onTap: () {},
                value: '1 minute',
              ),
              _SettingItem(
                icon: Icons.share_outlined,
                label: 'Consent & Data Sharing',
                onTap: () {},
              ),
              _SettingItem(
                icon: Icons.delete_outline_rounded,
                label: 'Delete Account',
                onTap: () => _showDeleteConfirm(context),
                color: SwasthioColors.accentCrimson,
              ),
            ],
          ),

          const SizedBox(height: SwasthioSpacing.s5),

          // ── Notifications ─────────────────────────────────────────────
          _SettingsGroup(
            label: 'Notifications',
            delay: 160,
            items: [
              _SettingItem(
                icon: Icons.notifications_outlined,
                label: 'Push Notifications',
                onTap: () {},
                trailing: _SettingToggle(value: true, onChanged: (_) {}),
              ),
              _SettingItem(
                icon: Icons.medication_outlined,
                label: 'Medication Reminders',
                onTap: () {},
                trailing: _SettingToggle(value: true, onChanged: (_) {}),
              ),
              _SettingItem(
                icon: Icons.calendar_today_outlined,
                label: 'Appointment Alerts',
                onTap: () {},
                trailing: _SettingToggle(value: true, onChanged: (_) {}),
              ),
              _SettingItem(
                icon: Icons.warning_amber_rounded,
                label: 'Critical Alerts',
                onTap: () {},
                trailing: _SettingToggle(value: true, onChanged: (_) {}),
              ),
            ],
          ),

          const SizedBox(height: SwasthioSpacing.s5),

          // ── Integrations ──────────────────────────────────────────────
          _SettingsGroup(
            label: 'Integrations',
            delay: 240,
            items: [
              _SettingItem(
                icon: Icons.health_and_safety_outlined,
                label: 'Health Connect',
                onTap: () {},
                value: 'Connected',
                valueColor: SwasthioColors.accentVital,
              ),
              _SettingItem(
                icon: Icons.watch_outlined,
                label: 'Wearable Devices',
                onTap: () {},
                value: 'Fitbit linked',
              ),
              _SettingItem(
                icon: Icons.medication_liquid_outlined,
                label: 'Pharmacy Integration',
                onTap: () {},
                value: 'MedPlus linked',
              ),
            ],
          ),

          const SizedBox(height: SwasthioSpacing.s5),

          // ── About ─────────────────────────────────────────────────────
          _SettingsGroup(
            label: 'About',
            delay: 320,
            items: [
              _SettingItem(
                icon: Icons.info_outline_rounded,
                label: 'App Version',
                onTap: () {},
                value: '1.0.0 (1)',
              ),
              _SettingItem(
                icon: Icons.privacy_tip_outlined,
                label: 'Privacy Policy',
                onTap: () {},
              ),
              _SettingItem(
                icon: Icons.description_outlined,
                label: 'Terms of Service',
                onTap: () {},
              ),
              _SettingItem(
                icon: Icons.help_outline_rounded,
                label: 'Help & Support',
                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: SwasthioSpacing.s6),

          // ── Sign Out ──────────────────────────────────────────────────
          _SignOutButton()
              .animate()
              .fadeIn(delay: 400.ms, duration: 300.ms),

          const SizedBox(height: SwasthioSpacing.s10),
        ],
      ),
    );
  }

  void _showDeleteConfirm(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: SwasthioColors.surface01,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Delete Account',
          style: SwasthioTypography.headingMd
              .copyWith(color: SwasthioColors.textPrimary),
        ),
        content: Text(
          'This will permanently delete your account and all health data. This action cannot be undone.',
          style: SwasthioTypography.bodyMd
              .copyWith(color: SwasthioColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Cancel',
              style: SwasthioTypography.labelLg
                  .copyWith(color: SwasthioColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Delete',
              style: SwasthioTypography.labelLg
                  .copyWith(color: SwasthioColors.accentCrimson),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Profile Tile ──────────────────────────────────────────────────────────────

class _ProfileTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(SwasthioSpacing.s4),
      decoration: BoxDecoration(
        color: SwasthioColors.surface01,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SwasthioColors.borderSubtle),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  SwasthioColors.accentPrimary.withOpacity(0.4),
                  SwasthioColors.accentViolet.withOpacity(0.4),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_rounded,
                color: Colors.white, size: 28),
          ),
          const SizedBox(width: SwasthioSpacing.s4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Arav Mehta',
                  style: SwasthioTypography.headingSm
                      .copyWith(color: SwasthioColors.textPrimary),
                ),
                const SizedBox(height: 2),
                Text(
                  'arav.mehta@example.com',
                  style: SwasthioTypography.bodySm
                      .copyWith(color: SwasthioColors.textTertiary),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded,
              color: SwasthioColors.textTertiary, size: 20),
        ],
      ),
    );
  }
}

// ── Settings Group ────────────────────────────────────────────────────────────

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({
    required this.label,
    required this.items,
    required this.delay,
  });

  final String label;
  final List<_SettingItem> items;
  final int delay;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: SwasthioTypography.labelSm.copyWith(
            color: SwasthioColors.textTertiary,
            letterSpacing: 1.6,
            fontSize: 10,
          ),
        ),
        const SizedBox(height: SwasthioSpacing.s2),
        Container(
          decoration: BoxDecoration(
            color: SwasthioColors.surface01,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: SwasthioColors.borderSubtle),
          ),
          child: Column(
            children: List.generate(items.length, (i) {
              final item = items[i];
              final isLast = i == items.length - 1;
              return Column(
                children: [
                  item,
                  if (!isLast)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: SwasthioSpacing.s4),
                      child: Divider(
                        height: 1,
                        thickness: 1,
                        color: SwasthioColors.borderSubtle,
                      ),
                    ),
                ],
              );
            }),
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: delay),
          duration: SwasthioMotion.dScene,
        )
        .slideY(begin: 0.02, end: 0, curve: SwasthioMotion.easeDecelerate);
  }
}

// ── Setting Item ──────────────────────────────────────────────────────────────

class _SettingItem extends StatelessWidget {
  const _SettingItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.value,
    this.valueColor,
    this.trailing,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? value;
  final Color? valueColor;
  final Widget? trailing;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final itemColor = color ?? SwasthioColors.textPrimary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: SwasthioSpacing.s4,
          vertical: 14,
        ),
        child: Row(
          children: [
            Icon(icon, color: color ?? SwasthioColors.textSecondary, size: 20),
            const SizedBox(width: SwasthioSpacing.s3),
            Expanded(
              child: Text(
                label,
                style: SwasthioTypography.bodyMd.copyWith(color: itemColor),
              ),
            ),
            if (value != null) ...[
              Text(
                value!,
                style: SwasthioTypography.bodySm.copyWith(
                  color: valueColor ?? SwasthioColors.textTertiary,
                ),
              ),
              const SizedBox(width: SwasthioSpacing.s2),
            ],
            if (trailing != null)
              trailing!
            else if (color == null)
              const Icon(Icons.chevron_right_rounded,
                  color: SwasthioColors.textTertiary, size: 18),
          ],
        ),
      ),
    );
  }
}

// ── Toggle ────────────────────────────────────────────────────────────────────

class _SettingToggle extends StatefulWidget {
  const _SettingToggle(
      {required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  State<_SettingToggle> createState() => _SettingToggleState();
}

class _SettingToggleState extends State<_SettingToggle> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: _value,
      onChanged: (v) {
        setState(() => _value = v);
        widget.onChanged(v);
      },
      activeColor: SwasthioColors.accentVital,
      inactiveThumbColor: SwasthioColors.textTertiary,
      inactiveTrackColor: SwasthioColors.surface02,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}

// ── Sign Out Button ───────────────────────────────────────────────────────────

class _SignOutButton extends StatelessWidget {
  const _SignOutButton();

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => context.go(SwasthioRoutes.welcome),
      style: TextButton.styleFrom(
        backgroundColor: SwasthioColors.accentCrimson.withOpacity(0.08),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
              color: SwasthioColors.accentCrimson.withOpacity(0.25)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.logout_rounded,
              color: SwasthioColors.accentCrimson, size: 18),
          const SizedBox(width: SwasthioSpacing.s2),
          Text(
            'Sign Out',
            style: SwasthioTypography.labelLg
                .copyWith(color: SwasthioColors.accentCrimson),
          ),
        ],
      ),
    );
  }
}
