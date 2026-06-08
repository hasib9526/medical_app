import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection.dart';
import '../../../domain/entities/alarm_entity.dart';
import '../../../domain/usecases/alarm/create_alarm_usecase.dart';
import '../../../domain/usecases/alarm/get_alarms_usecase.dart';
import '../../../domain/usecases/alarm/toggle_alarm_usecase.dart';

final alarmsByPatientProvider =
    StreamProvider.family<List<AlarmEntity>, int>((ref, patientId) {
  return sl<GetAlarmsByPatientUseCase>().watch(patientId);
});

final alarmNotifierProvider =
    AsyncNotifierProviderFamily<AlarmNotifier, List<AlarmEntity>, int>(
        AlarmNotifier.new);

class AlarmNotifier extends FamilyAsyncNotifier<List<AlarmEntity>, int> {
  @override
  Future<List<AlarmEntity>> build(int arg) async {
    final result = await sl<GetAlarmsByPatientUseCase>()(arg);
    return result.fold((_) => [], (list) => list);
  }

  Future<void> create(AlarmEntity alarm) async {
    final result = await sl<CreateAlarmUseCase>()(alarm);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }

  Future<void> toggle(int id, {required bool isActive}) async {
    final result = await sl<ToggleAlarmUseCase>()(id, isActive: isActive);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }

  Future<void> delete(int id) async {
    final result = await sl<DeleteAlarmUseCase>()(id);
    result.fold((_) => null, (_) => ref.invalidateSelf());
  }
}
