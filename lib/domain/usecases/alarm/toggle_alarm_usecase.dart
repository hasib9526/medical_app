import 'package:dartz/dartz.dart';

import '../../repositories/alarm_repository.dart';
import '../../../core/errors/failures.dart';

class ToggleAlarmUseCase {
  final AlarmRepository _repository;
  const ToggleAlarmUseCase(this._repository);

  Future<Either<Failure, int>> call(int id, {required bool isActive}) =>
      _repository.toggleAlarm(id, isActive);
}

class DeleteAlarmUseCase {
  final AlarmRepository _repository;
  const DeleteAlarmUseCase(this._repository);

  Future<Either<Failure, int>> call(int id) => _repository.deleteAlarm(id);
}
