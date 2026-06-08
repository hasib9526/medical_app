import 'package:dartz/dartz.dart';

import '../../entities/visit_history_entity.dart';
import '../../repositories/visit_history_repository.dart';
import '../../../core/errors/failures.dart';

class GetVisitsByPatientUseCase {
  final VisitHistoryRepository _repository;
  const GetVisitsByPatientUseCase(this._repository);

  Future<Either<Failure, List<VisitHistoryEntity>>> call(int patientId) =>
      _repository.getVisitsByPatient(patientId);

  Stream<List<VisitHistoryEntity>> watch(int patientId) =>
      _repository.watchVisitsByPatient(patientId);
}

class GetVisitsByDoctorUseCase {
  final VisitHistoryRepository _repository;
  const GetVisitsByDoctorUseCase(this._repository);

  Future<Either<Failure, List<VisitHistoryEntity>>> call(int doctorId) =>
      _repository.getVisitsByDoctor(doctorId);
}

class CreateVisitUseCase {
  final VisitHistoryRepository _repository;
  const CreateVisitUseCase(this._repository);

  Future<Either<Failure, int>> call(VisitHistoryEntity visit) =>
      _repository.createVisit(visit);
}

class UpdateVisitUseCase {
  final VisitHistoryRepository _repository;
  const UpdateVisitUseCase(this._repository);

  Future<Either<Failure, bool>> call(VisitHistoryEntity visit) =>
      _repository.updateVisit(visit);
}

class DeleteVisitUseCase {
  final VisitHistoryRepository _repository;
  const DeleteVisitUseCase(this._repository);

  Future<Either<Failure, int>> call(int id) => _repository.deleteVisit(id);
}
