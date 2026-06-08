import 'package:dartz/dartz.dart';

import '../entities/doctor_entity.dart';
import '../../core/errors/failures.dart';

abstract class DoctorRepository {
  Stream<List<DoctorEntity>> watchDoctorsByPatient(int patientId);
  Future<Either<Failure, List<DoctorEntity>>> getDoctorsByPatient(int patientId);
  Future<Either<Failure, int>> createDoctor(DoctorEntity doctor);
  Future<Either<Failure, bool>> updateDoctor(DoctorEntity doctor);
  Future<Either<Failure, int>> deleteDoctor(int id);
}
