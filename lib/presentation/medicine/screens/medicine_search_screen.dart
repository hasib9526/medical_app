import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/medicine_providers.dart';

class MedicineSearchScreen extends ConsumerWidget {
  const MedicineSearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(medicineSearchResultsProvider);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: const InputDecoration(
            hintText: 'Search medicine (e.g. Napa, Seclo)',
            border: InputBorder.none,
          ),
          onChanged: (v) =>
              ref.read(medicineSearchQueryProvider.notifier).state = v,
        ),
      ),
      body: results.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (medicines) => medicines.isEmpty
            ? const Center(child: Text('No medicines found.'))
            : ListView.builder(
                itemCount: medicines.length,
                itemBuilder: (context, i) {
                  final m = medicines[i];
                  return ListTile(
                    leading: const CircleAvatar(
                        child: Icon(Icons.medication_rounded)),
                    title: Text(m.brandName),
                    subtitle: Text('${m.genericName} · ${m.manufacturer}'),
                    trailing: Text(m.strength,
                        style: Theme.of(context).textTheme.bodySmall),
                    onTap: () => context.push('/medicines/${m.id}'),
                  );
                },
              ),
      ),
    );
  }
}
