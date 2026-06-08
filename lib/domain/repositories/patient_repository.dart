import 'package:dartz/dartz.dart';

import '../entities/patient_entity.dart';
import '../../core/errors/failures.dart';

abstract class PatientRepository {
  Stream<List<PatientEntity>> watchAllPatients();
  Future<Either<Failure, List<PatientEntity>>> getAllPatients();
  Future<Either<Failure, PatientEntity?>> getPatientById(int id);
  Future<Either<Failure, int>> createPatient(PatientEntity patient);
  Future<Either<Failure, bool>> updatePatient(PatientEntity patient);
  Future<Either<Failure, int>> deletePatient(int id);
}
