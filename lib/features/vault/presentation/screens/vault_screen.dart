import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/tokens/colors.dart';
import '../../../../core/design/tokens/typography.dart';
import '../../../../core/design/tokens/spacing.dart';
import '../../../../core/routing/routes.dart';

/// F1 — Medical Vault Screen
/// Secure health records repository with category tabs and document grid.
class VaultScreen extends StatefulWidget {
  const VaultScreen({super.key});

  @override
  State<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends State<VaultScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const _categories = [
    _VaultCategory(id: 'all', label: 'All', icon: Icons.folder_rounded),
    _VaultCategory(
        id: 'lab', label: 'Lab Reports', icon: Icons.science_outlined),
    _VaultCategory(
        id: 'prescription',
        label: 'Prescriptions',
        icon: Icons.receipt_long_outlined),
    _VaultCategory(
        id: 'imaging', label: 'Imaging', icon: Icons.image_outlined),
    _VaultCategory(
        id: 'insurance',
        label: 'Insurance',
        icon: Icons.health_and_safety_outlined),
    _VaultCategory(
        id: 'discharge', label: 'Discharge', icon: Icons.summarize_outlined),
  ];

  // Seed records
  final List<_VaultRecord> _records = const [
    _VaultRecord(
      id: 'r1',
      title: 'HbA1c Blood Panel',
      category: 'lab',
      subtitle: 'Metropolis Labs • 2 days ago',
      fileType: 'pdf',
      isNew: true,
    ),
    _VaultRecord(
      id: 'r2',
      title: 'Prescription — Losartan 50mg',
      category: 'prescription',
      subtitle: 'Dr. Priya Sharma • 1 week ago',
      fileType: 'pdf',
      isNew: false,
    ),
    _VaultRecord(
      id: 'r3',
      title: 'Chest X-Ray',
      category: 'imaging',
      subtitle: 'Apollo Radiology • 3 months ago',
      fileType: 'dcm',
      isNew: false,
    ),
    _VaultRecord(
      id: 'r4',
      title: 'Star Health Policy 2024',
      category: 'insurance',
      subtitle: 'Star Health • 6 months ago',
      fileType: 'pdf',
      isNew: false,
    ),
    _VaultRecord(
      id: 'r5',
      title: 'Discharge Summary — Oct 2023',
      category: 'discharge',
      subtitle: 'Apollo Hospitals • 6 months ago',
      fileType: 'pdf',
      isNew: false,
    ),
  ];

  int get _selectedCategoryIndex => _tabController.index;

  List<_VaultRecord> get _filteredRecords {
    final catId = _categories[_selectedCategoryIndex].id;
    if (catId == 'all') return _records;
    return _records.where((r) => r.category == catId).toList();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
        length: _categories.length, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
          'Health Vault',
          style: SwasthioTypography.headingMd
              .copyWith(color: SwasthioColors.textPrimary),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search_rounded),
            tooltip: 'Search records',
          ),
          IconButton(
            onPressed: () => _showUploadSheet(context),
            icon: const Icon(Icons.upload_rounded),
            tooltip: 'Upload document',
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: _CategoryTabBar(
            tabController: _tabController,
            categories: _categories,
          ),
        ),
      ),
      body: _filteredRecords.isEmpty
          ? const _EmptyVault()
          : ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: SwasthioSpacing.screenH,
                vertical: SwasthioSpacing.s4,
              ),
              itemCount: _filteredRecords.length,
              itemBuilder: (context, index) {
                return _RecordCard(
                  record: _filteredRecords[index],
                  index: index,
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showUploadSheet(context),
        backgroundColor: SwasthioColors.accentViolet,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }

  void _showUploadSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: SwasthioColors.surface01,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => _UploadSheet(),
    );
  }
}

// ── Category Tab Bar ──────────────────────────────────────────────────────────

class _CategoryTabBar extends StatelessWidget {
  const _CategoryTabBar({
    required this.tabController,
    required this.categories,
  });

  final TabController tabController;
  final List<_VaultCategory> categories;

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: tabController,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      indicator: BoxDecoration(
        color: SwasthioColors.accentViolet.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
            color: SwasthioColors.accentViolet.withOpacity(0.4)),
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle:
          SwasthioTypography.labelLg.copyWith(fontSize: 12),
      labelColor: SwasthioColors.accentViolet,
      unselectedLabelColor: SwasthioColors.textSecondary,
      dividerColor: Colors.transparent,
      padding: const EdgeInsets.symmetric(
          horizontal: SwasthioSpacing.screenH, vertical: 4),
      tabs: categories
          .map(
            (c) => Tab(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(c.icon, size: 14),
                  const SizedBox(width: 6),
                  Text(c.label),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

// ── Record Card ───────────────────────────────────────────────────────────────

class _RecordCard extends StatelessWidget {
  const _RecordCard({required this.record, required this.index});

  final _VaultRecord record;
  final int index;

  @override
  Widget build(BuildContext context) {
    final typeColor = _typeColor(record.category);
    final typeIcon = _typeIcon(record.category);

    return Container(
      margin: const EdgeInsets.only(bottom: SwasthioSpacing.s3),
      padding: const EdgeInsets.all(SwasthioSpacing.s4),
      decoration: BoxDecoration(
        color: SwasthioColors.surface01,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: record.isNew
              ? typeColor.withOpacity(0.3)
              : SwasthioColors.borderSubtle,
          width: record.isNew ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          // File type icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: typeColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: typeColor.withOpacity(0.25)),
            ),
            child: Icon(typeIcon, color: typeColor, size: 20),
          ),

          const SizedBox(width: SwasthioSpacing.s3),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        record.title,
                        style: SwasthioTypography.headingSm.copyWith(
                            color: SwasthioColors.textPrimary),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (record.isNew)
                      Container(
                        margin:
                            const EdgeInsets.only(left: SwasthioSpacing.s2),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: typeColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'NEW',
                          style: SwasthioTypography.labelSm.copyWith(
                            color: typeColor,
                            fontSize: 9,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      record.subtitle,
                      style: SwasthioTypography.bodySm.copyWith(
                          color: SwasthioColors.textTertiary),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: SwasthioColors.surface02,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        record.fileType.toUpperCase(),
                        style: SwasthioTypography.monoSm.copyWith(
                          color: SwasthioColors.textTertiary,
                          fontSize: 9,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: SwasthioSpacing.s2),

          IconButton(
            icon: const Icon(Icons.more_vert_rounded,
                color: SwasthioColors.textTertiary, size: 20),
            onPressed: () {},
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: 80 + index * 50),
          duration: 300.ms,
        )
        .slideY(begin: 0.03, end: 0, curve: Curves.easeOutCubic);
  }

  Color _typeColor(String category) {
    switch (category) {
      case 'lab':
        return SwasthioColors.accentAmber;
      case 'prescription':
        return SwasthioColors.accentVital;
      case 'imaging':
        return SwasthioColors.accentPrimary;
      case 'insurance':
        return SwasthioColors.accentViolet;
      case 'discharge':
        return SwasthioColors.textSecondary;
      default:
        return SwasthioColors.textSecondary;
    }
  }

  IconData _typeIcon(String category) {
    switch (category) {
      case 'lab':
        return Icons.science_outlined;
      case 'prescription':
        return Icons.receipt_long_outlined;
      case 'imaging':
        return Icons.image_outlined;
      case 'insurance':
        return Icons.health_and_safety_outlined;
      case 'discharge':
        return Icons.summarize_outlined;
      default:
        return Icons.description_outlined;
    }
  }
}

// ── Upload Sheet ──────────────────────────────────────────────────────────────

class _UploadSheet extends StatelessWidget {
  const _UploadSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(SwasthioSpacing.s6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add to Vault',
            style: SwasthioTypography.headingMd
                .copyWith(color: SwasthioColors.textPrimary),
          ),
          const SizedBox(height: SwasthioSpacing.s5),
          Row(
            children: [
              _UploadOption(
                icon: Icons.camera_alt_outlined,
                label: 'Camera',
                color: SwasthioColors.accentPrimary,
                onTap: () {},
              ),
              const SizedBox(width: SwasthioSpacing.s3),
              _UploadOption(
                icon: Icons.photo_library_outlined,
                label: 'Gallery',
                color: SwasthioColors.accentViolet,
                onTap: () {},
              ),
              const SizedBox(width: SwasthioSpacing.s3),
              _UploadOption(
                icon: Icons.attach_file_rounded,
                label: 'Files',
                color: SwasthioColors.accentAmber,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: SwasthioSpacing.s6),
        ],
      ),
    );
  }
}

class _UploadOption extends StatelessWidget {
  const _UploadOption({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: SwasthioSpacing.s4),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.25)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                style: SwasthioTypography.labelLg
                    .copyWith(color: color, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Empty State ───────────────────────────────────────────────────────────────

class _EmptyVault extends StatelessWidget {
  const _EmptyVault();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.folder_open_outlined,
              size: 56, color: SwasthioColors.textTertiary),
          const SizedBox(height: SwasthioSpacing.s3),
          Text(
            'No records found',
            style: SwasthioTypography.headingSm
                .copyWith(color: SwasthioColors.textSecondary),
          ),
          const SizedBox(height: 4),
          Text(
            'Upload your first document',
            style: SwasthioTypography.bodyMd
                .copyWith(color: SwasthioColors.textTertiary),
          ),
        ],
      ),
    );
  }
}

// ── Data Models ───────────────────────────────────────────────────────────────

class _VaultCategory {
  const _VaultCategory(
      {required this.id, required this.label, required this.icon});

  final String id;
  final String label;
  final IconData icon;
}

class _VaultRecord {
  const _VaultRecord({
    required this.id,
    required this.title,
    required this.category,
    required this.subtitle,
    required this.fileType,
    required this.isNew,
  });

  final String id;
  final String title;
  final String category;
  final String subtitle;
  final String fileType;
  final bool isNew;
}
