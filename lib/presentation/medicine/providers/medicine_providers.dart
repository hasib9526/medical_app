import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection.dart';
import '../../../domain/entities/medicine_entity.dart';
import '../../../domain/usecases/medicine/medicine_usecases.dart';

final medicineSearchQueryProvider = StateProvider<String>((ref) => '');

final medicineSearchResultsProvider =
    FutureProvider<List<MedicineEntity>>((ref) async {
  final query = ref.watch(medicineSearchQueryProvider);
  if (query.isEmpty) {
    final result = await sl<GetAllMedicinesUseCase>()();
    return result.fold((_) => [], (list) => list);
  }
  final result = await sl<SearchMedicinesUseCase>()(query);
  return result.fold((_) => [], (list) => list);
});
