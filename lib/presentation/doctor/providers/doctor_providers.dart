import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection.dart';
import '../../../domain/entities/doctor_entity.dart';
import '../../../domain/usecases/doctor/doctor_usecases.dart';

final doctorsByPatientProvider =
    StreamProvider.family<List<DoctorEntity>, int>((ref, patientId) {
  return sl<GetDoctorsByPatientUseCase>().watch(patientId);
});

final doctorNotifierProvider =
    AsyncNotifierProviderFamily<DoctorNotifier, List<DoctorEntity>, int>(
        DoctorNotifier.new);

class DoctorNotifier extends FamilyAsyncNotifier<List<DoctorEntity>, int> {
  @override
  Future<List<DoctorEntity>> build(int arg) async {
    final result = await sl<GetDoctorsByPatientUseCase>()(arg);
    return result.fold((_) => [], (list) => list);
  }

  Future<void> create(DoctorEntity doctor) async {
    final result = await sl<CreateDoctorUseCase>()(doctor);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }

  Future<void> updateItem(DoctorEntity doctor) async {
    final result = await sl<UpdateDoctorUseCase>()(doctor);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }

  Future<void> delete(int id) async {
    final result = await sl<DeleteDoctorUseCase>()(id);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }
}
