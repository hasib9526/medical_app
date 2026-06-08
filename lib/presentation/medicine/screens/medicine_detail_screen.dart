import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection.dart';
import '../../../domain/usecases/medicine/medicine_usecases.dart';
import '../../../domain/entities/medicine_entity.dart';

final _medicineDetailProvider =
    FutureProvider.family<MedicineEntity?, int>((ref, id) async {
  final result = await sl<GetAllMedicinesUseCase>()();
  return result.fold(
    (_) => null,
    (list) => list.where((m) => m.id == id).firstOrNull,
  );
});

class MedicineDetailScreen extends ConsumerWidget {
  final int medicineId;
  const MedicineDetailScreen({super.key, required this.medicineId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medicineAsync = ref.watch(_medicineDetailProvider(medicineId));

    return Scaffold(
      appBar: AppBar(title: const Text('Medicine Info')),
      body: medicineAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (medicine) {
          if (medicine == null) {
            return const Center(child: Text('Medicine not found.'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _InfoCard(title: medicine.brandName, subtitle: medicine.genericName),
              const SizedBox(height: 8),
              _DetailRow('Manufacturer', medicine.manufacturer),
              _DetailRow('Strength', medicine.strength),
              _DetailRow('Form', medicine.form),
              _DetailRow('Adult Dosage', medicine.adultDosage),
              if (medicine.childDosage != null)
                _DetailRow('Child Dosage', medicine.childDosage!),
              if (medicine.fdaPregnancyCategory != null)
                _DetailRow('FDA Category', medicine.fdaPregnancyCategory!),
              const SizedBox(height: 8),
              _ListSection('Indications', medicine.indications),
              _ListSection('Side Effects', medicine.sideEffects),
              _ListSection('Contraindications', medicine.contraindications),
              if (medicine.storageInstructions != null)
                _DetailRow('Storage', medicine.storageInstructions!),
            ],
          );
        },
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title, subtitle;
  const _InfoCard({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: Theme.of(context).textTheme.headlineSmall),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
          ]),
        ),
      );
}

class _DetailRow extends StatelessWidget {
  final String label, value;
  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 140,
              child: Text(label,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            Expanded(child: Text(value)),
          ],
        ),
      );
}

class _ListSection extends StatelessWidget {
  final String title;
  final List<String> items;
  const _ListSection(this.title, this.items);

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        ...items.map((i) => Padding(
              padding: const EdgeInsets.only(left: 8, top: 2),
              child: Text('• $i'),
            )),
      ],
    );
  }
}
