import 'package:dartz/dartz.dart';

import '../entities/alarm_entity.dart';
import '../../core/errors/failures.dart';

abstract class AlarmRepository {
  Stream<List<AlarmEntity>> watchAlarmsByPatient(int patientId);
  Future<Either<Failure, List<AlarmEntity>>> getActiveAlarms();
  Future<Either<Failure, List<AlarmEntity>>> getAlarmsByPatient(int patientId);
  Future<Either<Failure, int>> createAlarm(AlarmEntity alarm);
  Future<Either<Failure, bool>> updateAlarm(AlarmEntity alarm);
  Future<Either<Failure, int>> toggleAlarm(int id, bool isActive);
  Future<Either<Failure, int>> deleteAlarm(int id);
}
