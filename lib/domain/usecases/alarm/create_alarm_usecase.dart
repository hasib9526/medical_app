import 'package:dartz/dartz.dart';

import '../../entities/alarm_entity.dart';
import '../../repositories/alarm_repository.dart';
import '../../../core/errors/failures.dart';

class CreateAlarmUseCase {
  final AlarmRepository _repository;
  const CreateAlarmUseCase(this._repository);

  Future<Either<Failure, int>> call(AlarmEntity alarm) =>
      _repository.createAlarm(alarm);
}
