import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection.dart';
import '../../../domain/entities/visit_history_entity.dart';
import '../../../domain/usecases/visit_history/visit_history_usecases.dart';

// Stream provider — watches all visits for a given patient (real-time)
final visitsByPatientProvider =
    StreamProvider.family<List<VisitHistoryEntity>, int>((ref, patientId) {
  return sl<GetVisitsByPatientUseCase>().watch(patientId);
});

// Future provider — loads visits for a specific doctor once
final visitsByDoctorProvider =
    FutureProvider.family<List<VisitHistoryEntity>, int>((ref, doctorId) async {
  final result = await sl<GetVisitsByDoctorUseCase>()(doctorId);
  return result.fold((_) => [], (list) => list);
});

// Notifier for mutation operations (create / update / delete)
final visitNotifierProvider =
    AsyncNotifierProviderFamily<VisitNotifier, List<VisitHistoryEntity>, int>(
        VisitNotifier.new);

class VisitNotifier extends FamilyAsyncNotifier<List<VisitHistoryEntity>, int> {
  @override
  Future<List<VisitHistoryEntity>> build(int arg) async {
    final result = await sl<GetVisitsByPatientUseCase>()(arg);
    return result.fold((_) => [], (list) => list);
  }

  Future<void> create(VisitHistoryEntity visit) async {
    final result = await sl<CreateVisitUseCase>()(visit);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }

  Future<void> updateItem(VisitHistoryEntity visit) async {
    final result = await sl<UpdateVisitUseCase>()(visit);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }

  Future<void> delete(int id) async {
    final result = await sl<DeleteVisitUseCase>()(id);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }
}
