import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../domain/entities/alarm_entity.dart';
import '../../../domain/entities/medicine_entity.dart';
import '../providers/alarm_providers.dart';
import '../../medicine/providers/medicine_providers.dart';

class AlarmFormScreen extends ConsumerStatefulWidget {
  final int patientId;
  const AlarmFormScreen({super.key, required this.patientId});

  @override
  ConsumerState<AlarmFormScreen> createState() => _AlarmFormScreenState();
}

class _AlarmFormScreenState extends ConsumerState<AlarmFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dosageCtrl = TextEditingController();
  final _searchCtrl = TextEditingController();

  MealTiming _mealTiming = MealTiming.afterBreakfast;
  TimeOfDay _time = const TimeOfDay(hour: 8, minute: 0);
  final Set<int> _repeatDays = {1, 2, 3, 4, 5, 6, 7};
  MedicineEntity? _selectedMedicine;

  static const _dayLabels = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

  @override
  void dispose() {
    _dosageCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedMedicine == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a medicine first.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final alarm = AlarmEntity(
      uuid: const Uuid().v4(),
      patientId: widget.patientId,
      medicineId: _selectedMedicine!.id!,
      mealTiming: _mealTiming,
      dosageAmount: _dosageCtrl.text.trim(),
      scheduledHour: _time.hour,
      scheduledMinute: _time.minute,
      repeatDays: _repeatDays.toList()..sort(),
      startDate: DateTime.now(),
    );

    await ref
        .read(alarmNotifierProvider(widget.patientId).notifier)
        .create(alarm);

    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Reminder')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ── Medicine Search ──────────────────────────────────
            Text('Medicine', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            if (_selectedMedicine != null)
              _SelectedMedicineTile(
                medicine: _selectedMedicine!,
                onClear: () => setState(() {
                  _selectedMedicine = null;
                  _searchCtrl.clear();
                  ref.read(medicineSearchQueryProvider.notifier).state = '';
                }),
              )
            else ...[
              TextFormField(
                controller: _searchCtrl,
                decoration: const InputDecoration(
                  labelText: 'Search medicine',
                  hintText: 'e.g. Napa, Seclo, Sergel',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (v) =>
                    ref.read(medicineSearchQueryProvider.notifier).state = v,
              ),
              const SizedBox(height: 6),
              _MedicineSearchResults(
                onSelect: (medicine) {
                  setState(() => _selectedMedicine = medicine);
                  _searchCtrl.clear();
                  ref.read(medicineSearchQueryProvider.notifier).state = '';
                },
              ),
            ],
            const SizedBox(height: 16),

            // ── Dosage ───────────────────────────────────────────
            TextFormField(
              controller: _dosageCtrl,
              decoration: const InputDecoration(
                labelText: 'Dosage Amount',
                hintText: 'e.g. 1 tablet, 5ml, 2 capsules',
              ),
              validator: (v) =>
                  v == null || v.isEmpty ? 'Please enter dosage' : null,
            ),
            const SizedBox(height: 12),

            // ── Meal Timing ──────────────────────────────────────
            // ignore: deprecated_member_use
            DropdownButtonFormField<MealTiming>(
              value: _mealTiming,
              decoration: const InputDecoration(labelText: 'Meal Timing'),
              items: MealTiming.values
                  .map((m) => DropdownMenuItem<MealTiming>(
                        value: m,
                        child: Text(_mealTimingLabel(m)),
                      ))
                  .toList(),
              onChanged: (v) => setState(() => _mealTiming = v!),
            ),
            const SizedBox(height: 12),

            // ── Time ─────────────────────────────────────────────
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.access_time_rounded, color: Colors.blue),
              title: Text(
                  'Time: ${_time.hour.toString().padLeft(2, '0')}:${_time.minute.toString().padLeft(2, '0')}'),
              trailing: TextButton(
                  onPressed: _pickTime, child: const Text('Change')),
            ),
            const Divider(),

            // ── Repeat Days ──────────────────────────────────────
            const Text('Repeat on days:',
                style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              children: List.generate(7, (i) {
                final day = i + 1;
                return FilterChip(
                  label: Text(_dayLabels[i]),
                  selected: _repeatDays.contains(day),
                  onSelected: (v) => setState(
                      () => v ? _repeatDays.add(day) : _repeatDays.remove(day)),
                );
              }),
            ),
            const SizedBox(height: 24),

            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.alarm_add_rounded),
              label: const Text('Save Reminder'),
            ),
          ],
        ),
      ),
    );
  }

  String _mealTimingLabel(MealTiming m) => switch (m) {
        MealTiming.beforeBreakfast => 'Before Breakfast',
        MealTiming.afterBreakfast => 'After Breakfast',
        MealTiming.beforeLunch => 'Before Lunch',
        MealTiming.afterLunch => 'After Lunch',
        MealTiming.beforeDinner => 'Before Dinner',
        MealTiming.afterDinner => 'After Dinner',
        MealTiming.bedtime => 'Bedtime',
      };
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _SelectedMedicineTile extends StatelessWidget {
  final MedicineEntity medicine;
  final VoidCallback onClear;
  const _SelectedMedicineTile({required this.medicine, required this.onClear});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            const Icon(Icons.medication_rounded, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(medicine.brandName,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(
                    '${medicine.genericName} · ${medicine.strength} · ${medicine.manufacturer}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              onPressed: onClear,
            ),
          ],
        ),
      );
}

class _MedicineSearchResults extends ConsumerWidget {
  final ValueChanged<MedicineEntity> onSelect;
  const _MedicineSearchResults({required this.onSelect});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(medicineSearchQueryProvider);
    if (query.isEmpty) return const SizedBox.shrink();

    final resultsAsync = ref.watch(medicineSearchResultsProvider);
    return resultsAsync.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
      error: (e, _) => Text('Error: $e'),
      data: (medicines) {
        if (medicines.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(8),
            child: Text('No medicines found.',
                style: TextStyle(color: Colors.grey)),
          );
        }
        return Container(
          constraints: const BoxConstraints(maxHeight: 220),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: medicines.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final m = medicines[i];
              return ListTile(
                dense: true,
                leading: const Icon(Icons.medication_outlined, size: 18),
                title: Text(m.brandName,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle:
                    Text('${m.genericName} · ${m.strength}'),
                trailing: Text(m.manufacturer,
                    style: const TextStyle(fontSize: 11, color: Colors.grey)),
                onTap: () => onSelect(m),
              );
            },
          ),
        );
      },
    );
  }
}
