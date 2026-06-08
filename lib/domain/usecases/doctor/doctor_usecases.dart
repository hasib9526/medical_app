import 'package:dartz/dartz.dart';

import '../../entities/doctor_entity.dart';
import '../../repositories/doctor_repository.dart';
import '../../../core/errors/failures.dart';

class GetDoctorsByPatientUseCase {
  final DoctorRepository _repository;
  const GetDoctorsByPatientUseCase(this._repository);

  Future<Either<Failure, List<DoctorEntity>>> call(int patientId) =>
      _repository.getDoctorsByPatient(patientId);

  Stream<List<DoctorEntity>> watch(int patientId) =>
      _repository.watchDoctorsByPatient(patientId);
}

class CreateDoctorUseCase {
  final DoctorRepository _repository;
  const CreateDoctorUseCase(this._repository);

  Future<Either<Failure, int>> call(DoctorEntity doctor) =>
      _repository.createDoctor(doctor);
}

class UpdateDoctorUseCase {
  final DoctorRepository _repository;
  const UpdateDoctorUseCase(this._repository);

  Future<Either<Failure, bool>> call(DoctorEntity doctor) =>
      _repository.updateDoctor(doctor);
}

class DeleteDoctorUseCase {
  final DoctorRepository _repository;
  const DeleteDoctorUseCase(this._repository);

  Future<Either<Failure, int>> call(int id) => _repository.deleteDoctor(id);
}
