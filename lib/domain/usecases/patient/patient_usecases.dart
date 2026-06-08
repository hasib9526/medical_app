import 'package:dartz/dartz.dart';

import '../../entities/patient_entity.dart';
import '../../repositories/patient_repository.dart';
import '../../../core/errors/failures.dart';

class GetAllPatientsUseCase {
  final PatientRepository _repository;
  const GetAllPatientsUseCase(this._repository);

  Future<Either<Failure, List<PatientEntity>>> call() =>
      _repository.getAllPatients();

  Stream<List<PatientEntity>> watch() => _repository.watchAllPatients();
}

class CreatePatientUseCase {
  final PatientRepository _repository;
  const CreatePatientUseCase(this._repository);

  Future<Either<Failure, int>> call(PatientEntity patient) =>
      _repository.createPatient(patient);
}

class UpdatePatientUseCase {
  final PatientRepository _repository;
  const UpdatePatientUseCase(this._repository);

  Future<Either<Failure, bool>> call(PatientEntity patient) =>
      _repository.updatePatient(patient);
}

class DeletePatientUseCase {
  final PatientRepository _repository;
  const DeletePatientUseCase(this._repository);

  Future<Either<Failure, int>> call(int id) => _repository.deletePatient(id);
}
