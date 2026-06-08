import 'package:dartz/dartz.dart';

import '../../entities/alarm_entity.dart';
import '../../repositories/alarm_repository.dart';
import '../../../core/errors/failures.dart';

class GetAlarmsByPatientUseCase {
  final AlarmRepository _repository;
  const GetAlarmsByPatientUseCase(this._repository);

  Future<Either<Failure, List<AlarmEntity>>> call(int patientId) =>
      _repository.getAlarmsByPatient(patientId);

  Stream<List<AlarmEntity>> watch(int patientId) =>
      _repository.watchAlarmsByPatient(patientId);
}

class GetActiveAlarmsUseCase {
  final AlarmRepository _repository;
  const GetActiveAlarmsUseCase(this._repository);

  Future<Either<Failure, List<AlarmEntity>>> call() =>
      _repository.getActiveAlarms();
}
