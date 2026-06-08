import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../providers/visit_history_providers.dart';

class VisitHistoryListScreen extends ConsumerWidget {
  final int patientId;
  final int doctorId;
  final String doctorName;

  const VisitHistoryListScreen({
    super.key,
    required this.patientId,
    required this.doctorId,
    required this.doctorName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visitsAsync = ref.watch(visitsByPatientProvider(patientId));

    return Scaffold(
      appBar: AppBar(title: Text('Visits — $doctorName')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(
          '/patients/$patientId/doctors/$doctorId/visits/new',
        ),
        icon: const Icon(Icons.add),
        label: const Text('Add Visit'),
      ),
      body: visitsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (visits) {
          // Filter to visits for this specific doctor
          final doctorVisits =
              visits.where((v) => v.doctorId == doctorId).toList();

          if (doctorVisits.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.history_rounded, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('No visits recorded yet.',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: doctorVisits.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final v = doctorVisits[i];
              return _VisitCard(
                visit: v,
                onTap: () => context.push(
                  '/patients/$patientId/doctors/$doctorId/visits/${v.id}',
                ),
                onDelete: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Delete Visit?'),
                      content:
                          const Text('This will permanently delete the record.'),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('Cancel')),
                        TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('Delete',
                                style: TextStyle(color: Colors.red))),
                      ],
                    ),
                  );
                  if (confirm == true) {
                    await ref
                        .read(visitNotifierProvider(patientId).notifier)
                        .delete(v.id!);
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _VisitCard extends StatelessWidget {
  final dynamic visit;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _VisitCard(
      {required this.visit, required this.onTap, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd MMM yyyy');
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_today_rounded,
                      size: 16, color: Colors.blue),
                  const SizedBox(width: 6),
                  Text(fmt.format(visit.visitDate),
                      style:
                          const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const Spacer(),
                  IconButton(
                    icon:
                        const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                    onPressed: onDelete,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
              if (visit.chiefComplaint != null) ...[
                const SizedBox(height: 6),
                _InfoRow(Icons.sick_rounded, 'Complaint', visit.chiefComplaint!),
              ],
              if (visit.diagnosis != null) ...[
                const SizedBox(height: 4),
                _InfoRow(Icons.biotech_rounded, 'Diagnosis', visit.diagnosis!),
              ],
              if (visit.nextVisitDate != null) ...[
                const SizedBox(height: 4),
                _InfoRow(Icons.event_repeat_rounded, 'Next Visit',
                    fmt.format(visit.nextVisitDate!)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 14, color: Colors.grey),
          const SizedBox(width: 6),
          Text('$label: ',
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13, color: Colors.grey)),
          Expanded(
              child: Text(value,
                  style: const TextStyle(fontSize: 13),
                  overflow: TextOverflow.ellipsis)),
        ],
      );
}
