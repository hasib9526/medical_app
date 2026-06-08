import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../domain/entities/doctor_entity.dart';
import '../../../core/di/injection.dart';
import '../../../domain/usecases/doctor/doctor_usecases.dart';
import '../../visit_history/providers/visit_history_providers.dart';

class DoctorDetailScreen extends ConsumerWidget {
  final int patientId;
  final int doctorId;

  const DoctorDetailScreen({
    super.key,
    required this.patientId,
    required this.doctorId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visitsAsync = ref.watch(visitsByDoctorProvider(doctorId));

    return FutureBuilder<DoctorEntity?>(
      future: _loadDoctor(patientId),
      builder: (context, snapshot) {
        final doctor = snapshot.data;

        return Scaffold(
          appBar: AppBar(
            title: Text(doctor?.name ?? 'Doctor Details'),
            actions: [
              if (doctor != null)
                IconButton(
                  icon: const Icon(Icons.edit_rounded),
                  onPressed: () => context.push(
                    '/patients/$patientId/doctors/$doctorId/edit',
                  ),
                ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => context.push(
              '/patients/$patientId/doctors/$doctorId/visits/new',
            ),
            icon: const Icon(Icons.add),
            label: const Text('Add Visit'),
          ),
          body: snapshot.connectionState == ConnectionState.waiting
              ? const Center(child: CircularProgressIndicator())
              : doctor == null
                  ? const Center(child: Text('Doctor not found.'))
                  : ListView(
                      children: [
                        _DoctorInfoCard(doctor: doctor),
                        const Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Text(
                            'Visit History',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                        visitsAsync.when(
                          loading: () => const Padding(
                            padding: EdgeInsets.all(24),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                          error: (e, _) =>
                              Center(child: Text('Error loading visits: $e')),
                          data: (visits) {
                            if (visits.isEmpty) {
                              return const Padding(
                                padding: EdgeInsets.all(32),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Icon(Icons.history_rounded,
                                          size: 48, color: Colors.grey),
                                      SizedBox(height: 8),
                                      Text('No visits recorded.',
                                          style:
                                              TextStyle(color: Colors.grey)),
                                    ],
                                  ),
                                ),
                              );
                            }
                            return _VisitTimeline(
                              visits: visits,
                              patientId: patientId,
                              doctorId: doctorId,
                            );
                          },
                        ),
                        // Bottom padding for FAB
                        const SizedBox(height: 80),
                      ],
                    ),
        );
      },
    );
  }

  Future<DoctorEntity?> _loadDoctor(int patientId) async {
    final result = await sl<GetDoctorsByPatientUseCase>()(patientId);
    return result.fold(
      (_) => null,
      (list) => list.where((d) => d.id == doctorId).firstOrNull,
    );
  }
}

class _DoctorInfoCard extends StatelessWidget {
  final DoctorEntity doctor;
  const _DoctorInfoCard({required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor:
                      Theme.of(context).colorScheme.primaryContainer,
                  child: Text(
                    doctor.name[0].toUpperCase(),
                    style: TextStyle(
                      fontSize: 22,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(doctor.name,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(doctor.specialization,
                          style: TextStyle(color: Colors.grey.shade600)),
                    ],
                  ),
                ),
              ],
            ),
            if (doctor.chamberAddress != null) ...[
              const Divider(height: 24),
              _DetailRow(Icons.location_on_rounded, 'Chamber',
                  doctor.chamberAddress!),
            ],
            if (doctor.phoneNumber != null)
              _DetailRow(
                  Icons.phone_rounded, 'Phone', doctor.phoneNumber!),
            if (doctor.email != null)
              _DetailRow(Icons.email_rounded, 'Email', doctor.email!),
            if (doctor.notes != null)
              _DetailRow(Icons.notes_rounded, 'Notes', doctor.notes!),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _DetailRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: Colors.grey),
            const SizedBox(width: 8),
            SizedBox(
              width: 70,
              child: Text('$label:',
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            Expanded(child: Text(value)),
          ],
        ),
      );
}

class _VisitTimeline extends StatelessWidget {
  final List<dynamic> visits;
  final int patientId;
  final int doctorId;

  const _VisitTimeline({
    required this.visits,
    required this.patientId,
    required this.doctorId,
  });

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd MMM yyyy');
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: visits.length,
      itemBuilder: (context, i) {
        final v = visits[i];
        final isLast = i == visits.length - 1;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Timeline spine
              SizedBox(
                width: 52,
                child: Column(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      margin: const EdgeInsets.only(top: 14, left: 20),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          width: 2,
                          margin: const EdgeInsets.only(left: 25),
                          color: Colors.grey.shade300,
                        ),
                      ),
                  ],
                ),
              ),
              // Card content
              Expanded(
                child: GestureDetector(
                  onTap: () => context.push(
                    '/patients/$patientId/doctors/$doctorId/visits/${v.id}',
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(right: 12, bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(fmt.format(v.visitDate),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 13)),
                        if (v.chiefComplaint != null) ...[
                          const SizedBox(height: 4),
                          Text('Complaint: ${v.chiefComplaint}',
                              style: const TextStyle(fontSize: 12),
                              overflow: TextOverflow.ellipsis),
                        ],
                        if (v.diagnosis != null) ...[
                          const SizedBox(height: 2),
                          Text('Diagnosis: ${v.diagnosis}',
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600),
                              overflow: TextOverflow.ellipsis),
                        ],
                        if (v.prescriptionNotes != null) ...[
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .primaryContainer
                                  .withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              v.prescriptionNotes!,
                              style: const TextStyle(fontSize: 11),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                        if (v.nextVisitDate != null) ...[
                          const SizedBox(height: 4),
                          Row(children: [
                            const Icon(Icons.event_repeat_rounded,
                                size: 12, color: Colors.green),
                            const SizedBox(width: 4),
                            Text('Next: ${fmt.format(v.nextVisitDate!)}',
                                style: const TextStyle(
                                    fontSize: 11, color: Colors.green)),
                          ]),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
