import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../domain/entities/alarm_entity.dart';
import '../../dashboard/providers/dashboard_providers.dart';
import '../../alarm/providers/alarm_providers.dart';

// Provider: ALL alarms for the active patient — uses stream so list updates automatically
final _allAlarmsProvider = StreamProvider<List<AlarmEntity>>((ref) {
  final patient = ref.watch(activePatientProvider).asData?.value;
  if (patient == null || patient.id == null) return Stream.value([]);

  return ref.watch(alarmsByPatientProvider(patient.id!).stream);
});

class MedicationsScreen extends ConsumerStatefulWidget {
  const MedicationsScreen({super.key});

  @override
  ConsumerState<MedicationsScreen> createState() => _MedicationsScreenState();
}

class _MedicationsScreenState extends ConsumerState<MedicationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final alarmsAsync = ref.watch(_allAlarmsProvider);
    final activePatient = ref.watch(activePatientProvider).asData?.value;

    return Scaffold(
      backgroundColor: AppColors.obsidian,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('My Medications',
            style: TextStyle(
                color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.neonPurple,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.add_rounded,
                  color: Colors.white, size: 18),
            ),
            onPressed: () => context.push(
              '/medications/add',
              extra: {'patientId': activePatient?.id ?? 0},
            ),
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.glassBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: TabBar(
              controller: _tabs,
              indicator: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.neonPurple, Color(0xFF5B2FD4)],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.white,
              unselectedLabelColor: AppColors.textMuted,
              labelStyle:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              tabs: const [
                Tab(text: 'Morning'),
                Tab(text: 'Afternoon'),
                Tab(text: 'Evening'),
              ],
            ),
          ),
        ),
      ),
      body: alarmsAsync.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.neonPurple)),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (alarms) {
          if (alarms.isEmpty) {
            return _EmptyMedications(
              onAdd: () => context.push(
                '/medications/add',
                extra: {'patientId': activePatient?.id ?? 0},
              ),
            );
          }

          // Split by time of day
          final morning =
              alarms.where((a) => a.scheduledHour < 12).toList();
          final afternoon = alarms
              .where(
                  (a) => a.scheduledHour >= 12 && a.scheduledHour < 17)
              .toList();
          final evening =
              alarms.where((a) => a.scheduledHour >= 17).toList();

          return TabBarView(
            controller: _tabs,
            children: [
              _AlarmList(
                alarms: morning,
                patientId: activePatient?.id ?? 0,
                emptyLabel: 'No morning medications',
                ref: ref,
              ),
              _AlarmList(
                alarms: afternoon,
                patientId: activePatient?.id ?? 0,
                emptyLabel: 'No afternoon medications',
                ref: ref,
              ),
              _AlarmList(
                alarms: evening,
                patientId: activePatient?.id ?? 0,
                emptyLabel: 'No evening medications',
                ref: ref,
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Empty state ───────────────────────────────────────────────────────────────
class _EmptyMedications extends StatelessWidget {
  final VoidCallback onAdd;
  const _EmptyMedications({required this.onAdd});

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.neonPurpleDim,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.medication_rounded,
                    color: AppColors.neonPurple, size: 48),
              ),
              const SizedBox(height: 20),
              const Text('No medications yet',
                  style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              const Text('Add your first medication reminder',
                  style:
                      TextStyle(color: AppColors.textMuted, fontSize: 13),
                  textAlign: TextAlign.center),
              const SizedBox(height: 24),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.neonPurple,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14),
                ),
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add Medication',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      );
}

// ── Alarm list per tab ────────────────────────────────────────────────────────
class _AlarmList extends StatelessWidget {
  final List<AlarmEntity> alarms;
  final int patientId;
  final String emptyLabel;
  final WidgetRef ref;

  const _AlarmList({
    required this.alarms,
    required this.patientId,
    required this.emptyLabel,
    required this.ref,
  });

  @override
  Widget build(BuildContext context) {
    if (alarms.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.medication_rounded,
                color: AppColors.textMuted, size: 40),
            const SizedBox(height: 10),
            Text(emptyLabel,
                style: const TextStyle(
                    color: AppColors.textMuted, fontSize: 13)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
      itemCount: alarms.length,
      itemBuilder: (context, i) => _MedCard(
        alarm: alarms[i],
        patientId: patientId,
        ref: ref,
      ),
    );
  }
}

// ── Medication card ───────────────────────────────────────────────────────────
class _MedCard extends StatelessWidget {
  final AlarmEntity alarm;
  final int patientId;
  final WidgetRef ref;

  const _MedCard({
    required this.alarm,
    required this.patientId,
    required this.ref,
  });

  String get _timeStr {
    final h = alarm.scheduledHour.toString().padLeft(2, '0');
    final m = alarm.scheduledMinute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  String get _mealLabel => switch (alarm.mealTiming) {
        MealTiming.beforeBreakfast => 'Before Breakfast',
        MealTiming.afterBreakfast => 'After Breakfast',
        MealTiming.beforeLunch => 'Before Lunch',
        MealTiming.afterLunch => 'After Lunch',
        MealTiming.beforeDinner => 'Before Dinner',
        MealTiming.afterDinner => 'After Dinner',
        MealTiming.bedtime => 'Bedtime',
      };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Dismissible(
        key: Key('alarm_${alarm.id}'),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: AppColors.missed.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.delete_rounded,
              color: AppColors.missed, size: 26),
        ),
        confirmDismiss: (_) async {
          return await showDialog<bool>(
            context: context,
            builder: (_) => AlertDialog(
              backgroundColor: AppColors.obsidianCard,
              title: const Text('Delete Medication?',
                  style: TextStyle(color: AppColors.textPrimary)),
              content: const Text('This reminder will be removed.',
                  style: TextStyle(color: AppColors.textMuted)),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel',
                      style: TextStyle(color: AppColors.textMuted)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Delete',
                      style: TextStyle(color: AppColors.missed)),
                ),
              ],
            ),
          );
        },
        onDismissed: (_) {
          ref
              .read(alarmNotifierProvider(patientId).notifier)
              .delete(alarm.id!);
          // Refresh the list
          ref.invalidate(_allAlarmsProvider);
        },
        child: GlassContainer(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Medicine icon
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF7C4DFF), Color(0xFF5B2FD4)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.medication_rounded,
                    color: Colors.white, size: 26),
              ),
              const SizedBox(width: 14),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(alarm.dosageAmount,
                        style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(
                      '$_mealLabel · $_timeStr',
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        GlassBadge(
                          label: alarm.isActive ? 'Active' : 'Paused',
                          color: alarm.isActive
                              ? AppColors.taken
                              : AppColors.textMuted,
                        ),
                        const SizedBox(width: 8),
                        GlassBadge(
                          label: '${alarm.repeatDays.length}d/week',
                          color: AppColors.neonPurple,
                          icon: Icons.repeat_rounded,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Active toggle
              Switch(
                value: alarm.isActive,
                onChanged: (v) {
                  ref
                      .read(alarmNotifierProvider(patientId).notifier)
                      .toggle(alarm.id!, isActive: v);
                  ref.invalidate(_allAlarmsProvider);
                },
                thumbColor: WidgetStateProperty.resolveWith((s) =>
                    s.contains(WidgetState.selected)
                        ? AppColors.neonPurple
                        : AppColors.textMuted),
                trackColor: WidgetStateProperty.resolveWith((s) =>
                    s.contains(WidgetState.selected)
                        ? AppColors.neonPurpleDim
                        : AppColors.glassBg),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
