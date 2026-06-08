import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/patient_providers.dart';

class PatientListScreen extends ConsumerWidget {
  const PatientListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final patientsAsync = ref.watch(patientsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Patients')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/patients/new'),
        child: const Icon(Icons.add),
      ),
      body: patientsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (patients) => patients.isEmpty
            ? const Center(child: Text('No patients yet. Add one!'))
            : ListView.builder(
                itemCount: patients.length,
                itemBuilder: (context, index) {
                  final p = patients[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(p.name[0].toUpperCase()),
                    ),
                    title: Text(p.name),
                    subtitle: Text(
                        '${p.profileLabel} · Age ${p.age}${p.bloodGroup != null ? ' · ${p.bloodGroup}' : ''}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Reminders',
                          icon: const Icon(Icons.alarm_rounded,
                              color: Colors.orange),
                          onPressed: () =>
                              context.push('/patients/${p.id}/alarms'),
                        ),
                        IconButton(
                          tooltip: 'Doctors',
                          icon: const Icon(Icons.local_hospital_rounded,
                              color: Colors.blue),
                          onPressed: () =>
                              context.push('/patients/${p.id}/doctors'),
                        ),
                      ],
                    ),
                    onTap: () => context.push('/patients/${p.id}/edit'),
                  );
                },
              ),
      ),
    );
  }
}
