import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../data/datasources/medex_service.dart';

class MedexDetailScreen extends StatefulWidget {
  final MedexMedicine medicine;
  const MedexDetailScreen({super.key, required this.medicine});

  @override
  State<MedexDetailScreen> createState() => _MedexDetailScreenState();
}

class _MedexDetailScreenState extends State<MedexDetailScreen> {
  MedexMedicineDetail? _detail;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    setState(() { _loading = true; _error = null; });
    try {
      final detail =
          await MedexService().fetchDetail(widget.medicine.detailUrl);
      if (mounted) setState(() { _detail = detail; _loading = false; });
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.obsidian,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Hero header ─────────────────────────────────
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: AppColors.obsidianCard,
            flexibleSpace: FlexibleSpaceBar(
              background: _HeroHeader(medicine: widget.medicine),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.copy_rounded,
                    color: AppColors.textSecondary, size: 18),
                tooltip: 'Copy name',
                onPressed: () {
                  Clipboard.setData(
                      ClipboardData(text: widget.medicine.brandName));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Copied to clipboard'),
                      backgroundColor: AppColors.taken,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  );
                },
              ),
            ],
          ),

          // ── Body ────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Basic info chips
                _InfoChips(medicine: widget.medicine),
                const SizedBox(height: 20),

                if (_loading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: Column(
                        children: [
                          CircularProgressIndicator(
                              color: AppColors.neonPurple),
                          SizedBox(height: 12),
                          Text('Loading medicine details...',
                              style: TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 13)),
                        ],
                      ),
                    ),
                  )
                else if (_error != null)
                  GlassContainer(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Icon(Icons.wifi_off_rounded,
                            color: AppColors.missed, size: 32),
                        const SizedBox(height: 8),
                        const Text('Details load করা যায়নি',
                            style:
                                TextStyle(color: AppColors.textSecondary)),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                              backgroundColor: AppColors.neonPurple),
                          onPressed: _loadDetail,
                          icon: const Icon(Icons.refresh_rounded,
                              size: 16),
                          label: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                else if (_detail != null) ...[
                  // Price chip
                  if (_detail!.price.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.taken.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: AppColors.taken.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.attach_money_rounded,
                                    color: AppColors.taken, size: 14),
                                const SizedBox(width: 4),
                                Text(_detail!.price,
                                    style: const TextStyle(
                                        color: AppColors.taken,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (_detail!.indications.isNotEmpty)
                    _DetailSection(
                      icon: Icons.check_circle_outline_rounded,
                      title: 'Indications',
                      color: AppColors.taken,
                      content: _detail!.indications,
                    ),
                  if (_detail!.dosage.isNotEmpty)
                    _DetailSection(
                      icon: Icons.medication_rounded,
                      title: 'Dosage & Administration',
                      color: AppColors.neonPurple,
                      content: _detail!.dosage,
                    ),
                  if (_detail!.sideEffects.isNotEmpty)
                    _DetailSection(
                      icon: Icons.warning_amber_rounded,
                      title: 'Side Effects',
                      color: AppColors.upcoming,
                      content: _detail!.sideEffects,
                    ),
                  if (_detail!.contraindications.isNotEmpty)
                    _DetailSection(
                      icon: Icons.block_rounded,
                      title: 'Contraindications',
                      color: AppColors.missed,
                      content: _detail!.contraindications,
                    ),
                  if (_detail!.fdaPregnancyCategory.isNotEmpty)
                    _CategoryCard(
                        category: _detail!.fdaPregnancyCategory),
                  if (_detail!.pharmacology.isNotEmpty)
                    _DetailSection(
                      icon: Icons.biotech_rounded,
                      title: 'Pharmacology',
                      color: AppColors.teal,
                      content: _detail!.pharmacology,
                    ),
                  if (_detail!.drugInteractions.isNotEmpty)
                    _DetailSection(
                      icon: Icons.swap_horiz_rounded,
                      title: 'Drug Interactions',
                      color: AppColors.upcoming,
                      content: _detail!.drugInteractions,
                    ),
                  if (_detail!.storage.isNotEmpty)
                    _DetailSection(
                      icon: Icons.thermostat_rounded,
                      title: 'Storage',
                      color: AppColors.textSecondary,
                      content: _detail!.storage,
                    ),
                ],

                // Source link
                const SizedBox(height: 8),
                Center(
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.open_in_new_rounded,
                        size: 14, color: AppColors.textMuted),
                    label: const Text('View full details',
                        style: TextStyle(
                            color: AppColors.textMuted, fontSize: 11)),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Hero header ───────────────────────────────────────────────────────────────
class _HeroHeader extends StatelessWidget {
  final MedexMedicine medicine;
  const _HeroHeader({required this.medicine});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2D1B69), Color(0xFF0F0A20)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.neonPurpleDim,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: AppColors.neonPurple.withValues(alpha: 0.4)),
                ),
                child: const Icon(Icons.medication_rounded,
                    color: AppColors.neonPurple, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(medicine.brandName,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            height: 1.1)),
                    if (medicine.genericName.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(medicine.genericName,
                          style: TextStyle(
                              color: AppColors.neonPurpleLight
                                  .withValues(alpha: 0.8),
                              fontSize: 13)),
                    ],
                    if (medicine.manufacturer.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(medicine.manufacturer,
                          style: const TextStyle(
                              color: AppColors.textMuted, fontSize: 11)),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Info chips ────────────────────────────────────────────────────────────────
class _InfoChips extends StatelessWidget {
  final MedexMedicine medicine;
  const _InfoChips({required this.medicine});

  @override
  Widget build(BuildContext context) {
    final chips = <_ChipData>[
      if (medicine.strength.isNotEmpty)
        _ChipData(medicine.strength, AppColors.neonPurple,
            Icons.science_rounded),
      if (medicine.form.isNotEmpty)
        _ChipData(medicine.form, AppColors.teal, Icons.medication_liquid_rounded),
    ];

    if (chips.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: chips
          .map((c) => Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: c.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: c.color.withValues(alpha: 0.3), width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(c.icon, size: 12, color: c.color),
                    const SizedBox(width: 6),
                    Text(c.label,
                        style: TextStyle(
                            color: c.color,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

class _ChipData {
  final String label;
  final Color color;
  final IconData icon;
  const _ChipData(this.label, this.color, this.icon);
}

// ── Detail section ────────────────────────────────────────────────────────────
class _DetailSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final String content;

  const _DetailSection({
    required this.icon,
    required this.title,
    required this.color,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassContainer(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 15, color: color),
                const SizedBox(width: 8),
                Text(title,
                    style: TextStyle(
                        color: color,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3)),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}

// ── FDA Pregnancy category ────────────────────────────────────────────────────
class _CategoryCard extends StatelessWidget {
  final String category;
  const _CategoryCard({required this.category});

  Color get _color => switch (category.toUpperCase()) {
        'A' => AppColors.taken,
        'B' => const Color(0xFF60A5FA),
        'C' => AppColors.upcoming,
        'D' => AppColors.missed,
        'X' => const Color(0xFFDC2626),
        _ => AppColors.textMuted,
      };

  String get _label => switch (category.toUpperCase()) {
        'A' => 'Safest in pregnancy',
        'B' => 'Generally safe',
        'C' => 'Use with caution',
        'D' => 'Risk evidence exists',
        'X' => 'Contraindicated in pregnancy',
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassContainer(
        padding: const EdgeInsets.all(16),
        borderColor: _color.withValues(alpha: 0.3),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  category.toUpperCase(),
                  style: TextStyle(
                      color: _color,
                      fontSize: 20,
                      fontWeight: FontWeight.w900),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('FDA Pregnancy Category',
                      style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 11,
                          letterSpacing: 0.5)),
                  const SizedBox(height: 3),
                  Text(_label,
                      style: TextStyle(
                          color: _color,
                          fontSize: 13,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
