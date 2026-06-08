import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/doctor_providers.dart';

class DoctorListScreen extends ConsumerWidget {
  final int patientId;
  const DoctorListScreen({super.key, required this.patientId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final doctorsAsync = ref.watch(doctorsByPatientProvider(patientId));

    return Scaffold(
      appBar: AppBar(title: const Text('Doctors')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/patients/$patientId/doctors/new'),
        child: const Icon(Icons.person_add),
      ),
      body: doctorsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (doctors) => doctors.isEmpty
            ? const Center(child: Text('No doctors linked yet.'))
            : ListView.builder(
                itemCount: doctors.length,
                itemBuilder: (context, i) {
                  final d = doctors[i];
                  return ListTile(
                    leading: const CircleAvatar(
                        child: Icon(Icons.local_hospital_rounded)),
                    title: Text(d.name),
                    subtitle: Text(d.specialization),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push(
                      '/patients/$patientId/doctors/${d.id}',
                    ),
                  );
                },
              ),
      ),
    );
  }
}
