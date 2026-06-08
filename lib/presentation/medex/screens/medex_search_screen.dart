import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../data/datasources/medicine_search_service.dart';

// ── Providers ──────────────────────────────────────────────────────────────────
final _queryProvider = StateProvider<String>((ref) => '');

final _resultsProvider = FutureProvider<List<Medicine>>((ref) async {
  final query = ref.watch(_queryProvider);
  if (query.trim().length < 2) return [];
  return MedicineSearchService.search(query);
});

// ── Screen ─────────────────────────────────────────────────────────────────────
class MedexSearchScreen extends ConsumerStatefulWidget {
  const MedexSearchScreen({super.key});

  @override
  ConsumerState<MedexSearchScreen> createState() => _MedexSearchScreenState();
}

class _MedexSearchScreenState extends ConsumerState<MedexSearchScreen> {
  final _ctrl = TextEditingController();
  Timer? _debounce;

  void setQuery(String s) {
    _debounce?.cancel();
    _ctrl.text = s;
    _ctrl.selection = TextSelection.collapsed(offset: s.length);
    ref.read(_queryProvider.notifier).state = s;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(_queryProvider);
    final resultsAsync = ref.watch(_resultsProvider);

    return Scaffold(
      backgroundColor: AppColors.obsidian,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          'Medicine Search',
          style: TextStyle(
              color: AppColors.textPrimary, fontWeight: FontWeight.w700),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.neonPurpleDim,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                  color: AppColors.neonPurple.withValues(alpha: 0.3)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.offline_bolt_rounded,
                    color: AppColors.neonPurple, size: 12),
                SizedBox(width: 4),
                Text('Offline',
                    style: TextStyle(
                        color: AppColors.neonPurple,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Search bar ────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              controller: _ctrl,
              autofocus: true,
              style: const TextStyle(
                  color: AppColors.textPrimary, fontSize: 15),
              decoration: InputDecoration(
                hintText: 'Napa, Seclo, Rifamax, Algin...',
                prefixIcon: const Icon(Icons.search_rounded,
                    color: AppColors.neonPurple, size: 20),
                suffixIcon: query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded,
                            color: AppColors.textMuted, size: 18),
                        onPressed: () => setQuery(''),
                      )
                    : null,
              ),
              onChanged: (v) {
                _debounce?.cancel();
                _debounce = Timer(const Duration(milliseconds: 300), () {
                  ref.read(_queryProvider.notifier).state = v.trim();
                });
              },
            ),
          ),

          // ── Results ───────────────────────────────────────────
          Expanded(
            child: query.trim().length < 2
                ? _Hints(onTap: setQuery)
                : resultsAsync.when(
                    loading: () => const Center(
                      child: CircularProgressIndicator(
                          color: AppColors.neonPurple),
                    ),
                    error: (e, _) => Center(
                      child: Text(e.toString(),
                          style: const TextStyle(color: AppColors.missed)),
                    ),
                    data: (medicines) => medicines.isEmpty
                        ? _NoResults(query: query)
                        : _ResultList(medicines: medicines),
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Hints ──────────────────────────────────────────────────────────────────────
class _Hints extends StatelessWidget {
  final void Function(String) onTap;
  const _Hints({required this.onTap});

  @override
  Widget build(BuildContext context) {
    const suggestions = [
      'Napa', 'Seclo', 'Sergel', 'Ace', 'Rifamax',
      'Algin', 'Alatrol', 'Amoxil', 'Metformin',
      'Amlodipine', 'Atorva', 'Ciproflox',
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Popular searches',
              style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: suggestions
                .map((s) => GestureDetector(
                      onTap: () => onTap(s),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.purpleCard,
                          borderRadius: BorderRadius.circular(20),
                          border:
                              Border.all(color: AppColors.glassBorder),
                        ),
                        child: Text(s,
                            style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13)),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 20),
          GlassContainer(
            padding: const EdgeInsets.all(14),
            child: const Row(
              children: [
                Icon(Icons.info_outline_rounded,
                    color: AppColors.neonPurple, size: 16),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '300+ Bangladeshi medicines — works offline',
                    style:
                        TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── No results ─────────────────────────────────────────────────────────────────
class _NoResults extends StatelessWidget {
  final String query;
  const _NoResults({required this.query});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off_rounded,
                color: AppColors.textMuted, size: 48),
            const SizedBox(height: 12),
            Text('"$query" পাওয়া যায়নি',
                style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            const Text('অন্য নামে search করুন',
                style:
                    TextStyle(color: AppColors.textMuted, fontSize: 13)),
          ],
        ),
      );
}

// ── Result list ────────────────────────────────────────────────────────────────
class _ResultList extends StatelessWidget {
  final List<Medicine> medicines;
  const _ResultList({required this.medicines});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      itemCount: medicines.length,
      itemBuilder: (context, i) => _MedicineCard(medicine: medicines[i]),
    );
  }
}

// ── Medicine card ──────────────────────────────────────────────────────────────
class _MedicineCard extends StatelessWidget {
  final Medicine medicine;
  const _MedicineCard({required this.medicine});

  Color get _categoryColor => switch (medicine.category) {
        'Antibiotic' => const Color(0xFFEF4444),
        'Antacid' => AppColors.teal,
        'Analgesic' => AppColors.upcoming,
        'Antihypertensive' => const Color(0xFF60A5FA),
        'Antidiabetic' => AppColors.taken,
        'Antihistamine' => const Color(0xFFA78BFA),
        _ => AppColors.neonPurple,
      };

  @override
  Widget build(BuildContext context) {
    final info = [
      if (medicine.generic.isNotEmpty) medicine.generic,
      if (medicine.strength.isNotEmpty) medicine.strength,
    ].join(' · ');

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassContainer(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            // Icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: _categoryColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: _categoryColor.withValues(alpha: 0.3)),
              ),
              child: Icon(Icons.medication_rounded,
                  color: _categoryColor, size: 22),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(medicine.brand,
                      style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700)),
                  if (info.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(info,
                        style: const TextStyle(
                            color: AppColors.textMuted, fontSize: 12),
                        overflow: TextOverflow.ellipsis),
                  ],
                  const SizedBox(height: 4),
                  Text(medicine.company,
                      style: TextStyle(
                          color: _categoryColor.withValues(alpha: 0.8),
                          fontSize: 11,
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ),

            // Form + category badges
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (medicine.form.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _categoryColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(medicine.form,
                        style: TextStyle(
                            color: _categoryColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w600)),
                  ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.purpleCard,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(medicine.category,
                      style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 9,
                          fontWeight: FontWeight.w500)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
