import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection.dart';
import '../../../domain/entities/patient_entity.dart';
import '../../../domain/usecases/patient/patient_usecases.dart';

final patientsStreamProvider = StreamProvider<List<PatientEntity>>((ref) {
  return sl<GetAllPatientsUseCase>().watch();
});

final patientNotifierProvider =
    AsyncNotifierProvider<PatientNotifier, List<PatientEntity>>(
        PatientNotifier.new);

class PatientNotifier extends AsyncNotifier<List<PatientEntity>> {
  @override
  Future<List<PatientEntity>> build() async {
    final result = await sl<GetAllPatientsUseCase>()();
    return result.fold((_) => [], (list) => list);
  }

  Future<void> create(PatientEntity patient) async {
    final result = await sl<CreatePatientUseCase>()(patient);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }

  Future<void> updateItem(PatientEntity patient) async {
    final result = await sl<UpdatePatientUseCase>()(patient);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }

  Future<void> delete(int id) async {
    final result = await sl<DeletePatientUseCase>()(id);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }
}
