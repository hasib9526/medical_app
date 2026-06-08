import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../data/datasources/medicine_search_service.dart';
import '../../../domain/entities/alarm_entity.dart';
import '../../alarm/providers/alarm_providers.dart';

class AddMedicationScreen extends ConsumerStatefulWidget {
  final int patientId;
  const AddMedicationScreen({super.key, required this.patientId});

  @override
  ConsumerState<AddMedicationScreen> createState() =>
      _AddMedicationScreenState();
}

class _AddMedicationScreenState extends ConsumerState<AddMedicationScreen> {
  final _searchCtrl = TextEditingController();
  final _dosageCtrl = TextEditingController(text: '1');

  Medicine? _selectedMedicine;
  int _dosageCount = 1;
  String _dosageType = 'Tablet';
  MealTiming _mealTiming = MealTiming.afterBreakfast;
  TimeOfDay _time = const TimeOfDay(hour: 8, minute: 0);
  final Set<int> _repeatDays = {1, 2, 3, 4, 5, 6, 7};

  static const _dosageTypes = ['Tablet', 'Capsule', 'Syrup', 'Injection'];
  static const _dayLabels = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

  @override
  void dispose() {
    _searchCtrl.dispose();
    _dosageCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.neonPurple,
            surface: AppColors.obsidianCard,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _time = picked);
  }

  Future<void> _save() async {
    // Guard: patient must exist
    if (widget.patientId <= 0) {
      _showSnack('আগে একটি Patient Profile তৈরি করুন');
      return;
    }

    if (_selectedMedicine == null) {
      _showSnack('Medicine select করুন — search box এ টাইপ করুন');
      return;
    }

    if (_repeatDays.isEmpty) {
      _showSnack('কমপক্ষে একটি repeat day select করুন');
      return;
    }

    // Use typed text if available, otherwise fall back to counter
    final typedText = _dosageCtrl.text.trim();
    final count = int.tryParse(typedText) ?? _dosageCount;
    final unit = _dosageType.toLowerCase();
    final dosageAmount =
        '${_selectedMedicine!.brand} — $count $unit${count > 1 ? 's' : ''}';

    final alarm = AlarmEntity(
      uuid: const Uuid().v4(),
      patientId: widget.patientId,
      medicineId: 0,
      mealTiming: _mealTiming,
      dosageAmount: dosageAmount,
      scheduledHour: _time.hour,
      scheduledMinute: _time.minute,
      repeatDays: _repeatDays.toList()..sort(),
      startDate: DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
    );

    try {
      await ref
          .read(alarmNotifierProvider(widget.patientId).notifier)
          .create(alarm);

      if (mounted) {
        _showSuccessSnack('Medication saved successfully!');
        await Future.delayed(const Duration(milliseconds: 800));
        if (mounted) context.pop();
      }
    } catch (e) {
      if (mounted) _showSnack('Save failed: ${e.toString()}');
    }
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: AppColors.missed,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  void _showSuccessSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(
        children: [
          const Icon(Icons.check_circle_rounded,
              color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Text(msg),
        ],
      ),
      backgroundColor: AppColors.taken,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.obsidian,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Add Medication',
            style: TextStyle(
                color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
        children: [
          // ── Medicine Search ─────────────────────────────
          _SectionHeader(title: 'Medicine', icon: Icons.medication_rounded),
          const SizedBox(height: 10),
          if (_selectedMedicine != null)
            _SelectedMedicineCard(
              medicine: _selectedMedicine!,
              onClear: () {
                setState(() {
                  _selectedMedicine = null;
                  _searchCtrl.clear();
                });
              },
            )
          else ...[
            _GlassTextField(
              controller: _searchCtrl,
              hint: 'Search — Napa, Seclo, Rifamax, Algin...',
              icon: Icons.search_rounded,
              onChanged: (v) => setState(() {}),
            ),
            const SizedBox(height: 6),
            _MedicineDropdown(
              query: _searchCtrl.text,
              onSelect: (m) => setState(() => _selectedMedicine = m),
            ),
          ],
          const SizedBox(height: 20),

          // ── Dosage Type ─────────────────────────────────
          _SectionHeader(title: 'Dosage Type', icon: Icons.science_rounded),
          const SizedBox(height: 10),
          _DosageTypeSelector(
            selected: _dosageType,
            options: _dosageTypes,
            onChanged: (v) => setState(() => _dosageType = v),
          ),
          const SizedBox(height: 20),

          // ── Dosage Amount ───────────────────────────────
          _SectionHeader(title: 'Amount', icon: Icons.pin_rounded),
          const SizedBox(height: 10),
          Row(
            children: [
              // Counter buttons
              _CounterBtn(
                icon: Icons.remove_rounded,
                onTap: () {
                  if (_dosageCount > 1) {
                    setState(() {
                      _dosageCount--;
                      _dosageCtrl.text = _dosageCount.toString();
                    });
                  }
                },
              ),
              const SizedBox(width: 12),
              // Editable text field
              Expanded(
                child: TextField(
                  controller: _dosageCtrl,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.purpleCard,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.glassBorder),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.glassBorder),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                          color: AppColors.neonPurple, width: 1.5),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 8),
                    hintText: '1',
                    hintStyle: const TextStyle(color: AppColors.textMuted),
                    suffixText: _dosageType.toLowerCase(),
                    suffixStyle: const TextStyle(
                        color: AppColors.textMuted, fontSize: 13),
                  ),
                  onChanged: (v) {
                    final n = int.tryParse(v);
                    if (n != null && n > 0) {
                      setState(() => _dosageCount = n);
                    }
                  },
                ),
              ),
              const SizedBox(width: 12),
              _CounterBtn(
                icon: Icons.add_rounded,
                onTap: () => setState(() {
                  _dosageCount++;
                  _dosageCtrl.text = _dosageCount.toString();
                }),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // ── Meal Timing ─────────────────────────────────
          _SectionHeader(title: 'Meal Timing', icon: Icons.restaurant_rounded),
          const SizedBox(height: 10),
          _MealTimingSelector(
            selected: _mealTiming,
            onChanged: (v) => setState(() => _mealTiming = v),
          ),
          const SizedBox(height: 20),

          // ── Time ────────────────────────────────────────
          _SectionHeader(title: 'Reminder Time', icon: Icons.access_time_rounded),
          const SizedBox(height: 10),
          GlassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            onTap: _pickTime,
            child: Row(
              children: [
                const Icon(Icons.schedule_rounded,
                    color: AppColors.neonPurple, size: 20),
                const SizedBox(width: 12),
                Text(
                  '${_time.hour.toString().padLeft(2, '0')}:${_time.minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
                const Spacer(),
                const Text('Tap to change',
                    style: TextStyle(
                        color: AppColors.textMuted, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ── Repeat Days ─────────────────────────────────
          _SectionHeader(
              title: 'Repeat', icon: Icons.repeat_rounded),
          const SizedBox(height: 10),
          _RepeatDaySelector(
            selected: _repeatDays,
            labels: _dayLabels,
            onToggle: (day, selected) => setState(() =>
                selected ? _repeatDays.add(day) : _repeatDays.remove(day)),
          ),
          const SizedBox(height: 28),

          // ── OCR Placeholder ─────────────────────────────
          GlassContainer(
            padding: const EdgeInsets.all(16),
            borderColor: AppColors.tealDim,
            onTap: () => _showSnack('OCR feature coming soon'),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.tealDim,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.document_scanner_rounded,
                      color: AppColors.teal, size: 20),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Scan Rx / Prescription',
                        style: TextStyle(
                            color: AppColors.teal,
                            fontSize: 14,
                            fontWeight: FontWeight.w600)),
                    Text('Auto-fill from prescription image',
                        style: TextStyle(
                            color: AppColors.textMuted, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),

      // ── Save Button ─────────────────────────────────────
      floatingActionButton: SizedBox(
        width: MediaQuery.of(context).size.width - 32,
        child: FloatingActionButton.extended(
          backgroundColor: AppColors.neonPurple,
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          onPressed: _save,
          label: const Text('Save Medication',
              style:
                  TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          icon: const Icon(Icons.check_rounded),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  const _SectionHeader({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(icon, size: 14, color: AppColors.neonPurple),
          const SizedBox(width: 6),
          Text(title.toUpperCase(),
              style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2)),
        ],
      );
}

class _GlassTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final ValueChanged<String> onChanged;

  const _GlassTextField({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: AppColors.textMuted, size: 18),
        ),
      );
}

class _SelectedMedicineCard extends StatelessWidget {
  final Medicine medicine;
  final VoidCallback onClear;
  const _SelectedMedicineCard({required this.medicine, required this.onClear});

  @override
  Widget build(BuildContext context) => GlassContainer(
        padding: const EdgeInsets.all(14),
        borderColor: AppColors.neonPurpleDim,
        gradient: const LinearGradient(
          colors: [Color(0x227C4DFF), Color(0x110B0F19)],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.neonPurpleDim,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.medication_rounded,
                  color: AppColors.neonPurple, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(medicine.brand,
                      style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 15)),
                  Text(
                    [medicine.generic, medicine.strength, medicine.company]
                        .where((s) => s.isNotEmpty)
                        .join(' · '),
                    style: const TextStyle(
                        color: AppColors.textMuted, fontSize: 11),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close_rounded,
                  color: AppColors.textMuted, size: 18),
              onPressed: onClear,
            ),
          ],
        ),
      );
}

class _MedicineDropdown extends StatefulWidget {
  final String query;
  final ValueChanged<Medicine> onSelect;
  const _MedicineDropdown({required this.query, required this.onSelect});

  @override
  State<_MedicineDropdown> createState() => _MedicineDropdownState();
}

class _MedicineDropdownState extends State<_MedicineDropdown> {
  List<Medicine> _results = [];

  @override
  void didUpdateWidget(_MedicineDropdown old) {
    super.didUpdateWidget(old);
    if (old.query != widget.query) _runSearch();
  }

  @override
  void initState() {
    super.initState();
    _runSearch();
  }

  Future<void> _runSearch() async {
    final r = await MedicineSearchService.search(widget.query);
    if (mounted) setState(() => _results = r);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.query.trim().length < 2) return const SizedBox.shrink();
    if (_results.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Text('No results found',
            style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
      );
    }
    return GlassContainer(
      padding: EdgeInsets.zero,
      child: Column(
        children: _results
            .take(6)
            .map((m) => ListTile(
                  dense: true,
                  title: Text(m.brand,
                      style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13)),
                  subtitle: Text(
                    [m.generic, m.strength].where((s) => s.isNotEmpty).join(' · '),
                    style: const TextStyle(
                        color: AppColors.textMuted, fontSize: 11),
                  ),
                  trailing: Text(m.company,
                      style: const TextStyle(
                          color: AppColors.neonPurple, fontSize: 10)),
                  onTap: () => widget.onSelect(m),
                ))
            .toList(),
      ),
    );
  }
}

class _DosageTypeSelector extends StatelessWidget {
  final String selected;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const _DosageTypeSelector(
      {required this.selected,
      required this.options,
      required this.onChanged});

  @override
  Widget build(BuildContext context) => Row(
        children: options
            .map((opt) => Expanded(
                  child: GestureDetector(
                    onTap: () => onChanged(opt),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: EdgeInsets.only(
                          right: opt != options.last ? 8 : 0),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        gradient: selected == opt
                            ? const LinearGradient(
                                colors: [
                                  AppColors.neonPurple,
                                  Color(0xFF5B2FD4)
                                ],
                              )
                            : null,
                        color: selected == opt ? null : AppColors.glassBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected == opt
                              ? AppColors.neonPurple
                              : AppColors.glassBorder,
                        ),
                      ),
                      child: Text(opt,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: selected == opt
                                  ? Colors.white
                                  : AppColors.textMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                ))
            .toList(),
      );
}

class _CounterBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CounterBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.neonPurpleDim,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.neonPurple.withValues(alpha: 0.4)),
          ),
          child: Icon(icon, color: AppColors.neonPurple, size: 22),
        ),
      );
}

class _MealTimingSelector extends StatelessWidget {
  final MealTiming selected;
  final ValueChanged<MealTiming> onChanged;

  const _MealTimingSelector(
      {required this.selected, required this.onChanged});

  static const _labels = {
    MealTiming.beforeBreakfast: 'Before Breakfast',
    MealTiming.afterBreakfast: 'After Breakfast',
    MealTiming.beforeLunch: 'Before Lunch',
    MealTiming.afterLunch: 'After Lunch',
    MealTiming.beforeDinner: 'Before Dinner',
    MealTiming.afterDinner: 'After Dinner',
    MealTiming.bedtime: 'Bedtime',
  };

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: MealTiming.values
            .map((m) => GestureDetector(
                  onTap: () => onChanged(m),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected == m
                          ? AppColors.neonPurple
                          : AppColors.glassBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected == m
                            ? AppColors.neonPurple
                            : AppColors.glassBorder,
                      ),
                    ),
                    child: Text(_labels[m]!,
                        style: TextStyle(
                            color: selected == m
                                ? Colors.white
                                : AppColors.textMuted,
                            fontSize: 12,
                            fontWeight: FontWeight.w500)),
                  ),
                ))
            .toList(),
      );
}

class _RepeatDaySelector extends StatelessWidget {
  final Set<int> selected;
  final List<String> labels;
  final void Function(int day, bool selected) onToggle;

  const _RepeatDaySelector(
      {required this.selected,
      required this.labels,
      required this.onToggle});

  @override
  Widget build(BuildContext context) => Row(
        children: List.generate(7, (i) {
          final day = i + 1;
          final isOn = selected.contains(day);
          return Expanded(
            child: GestureDetector(
              onTap: () => onToggle(day, !isOn),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: EdgeInsets.only(right: i < 6 ? 6 : 0),
                height: 44,
                decoration: BoxDecoration(
                  gradient: isOn
                      ? const LinearGradient(
                          colors: [AppColors.neonPurple, Color(0xFF5B2FD4)],
                        )
                      : null,
                  color: isOn ? null : AppColors.glassBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isOn
                        ? AppColors.neonPurple
                        : AppColors.glassBorder,
                  ),
                ),
                child: Center(
                  child: Text(labels[i],
                      style: TextStyle(
                          color: isOn ? Colors.white : AppColors.textMuted,
                          fontSize: 11,
                          fontWeight: FontWeight.w700)),
                ),
              ),
            ),
          );
        }),
      );
}
