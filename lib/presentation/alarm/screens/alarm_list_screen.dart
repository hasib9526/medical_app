import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/alarm_providers.dart';

class AlarmListScreen extends ConsumerWidget {
  final int patientId;
  const AlarmListScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alarmsAsync = ref.watch(alarmsByPatientProvider(patientId));

    return Scaffold(
      appBar: AppBar(title: const Text('Reminders')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/patients/$patientId/alarms/new'),
        child: const Icon(Icons.add_alarm),
      ),
      body: alarmsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (alarms) => alarms.isEmpty
            ? const Center(child: Text('No reminders yet.'))
            : ListView.builder(
                itemCount: alarms.length,
                itemBuilder: (context, i) {
                  final a = alarms[i];
                  final time =
                      '${a.scheduledHour.toString().padLeft(2, '0')}:${a.scheduledMinute.toString().padLeft(2, '0')}';
                  return ListTile(
                    leading: const Icon(Icons.alarm_rounded),
                    title: Text(a.dosageAmount),
                    subtitle: Text('$time · ${a.mealTiming.name}'),
                    trailing: Switch(
                      value: a.isActive,
                      onChanged: (v) => ref
                          .read(alarmNotifierProvider(patientId).notifier)
                          .toggle(a.id!, isActive: v),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
