import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' show Value;

import '../../domain/entities/doctor_entity.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../../core/errors/failures.dart';
import '../database/app_database.dart';

class DoctorRepositoryImpl implements DoctorRepository {
  final AppDatabase _db;
  const DoctorRepositoryImpl(this._db);

  @override
  Stream<List<DoctorEntity>> watchDoctorsByPatient(int patientId) =>
      _db.doctorDao.watchDoctorsByPatient(patientId).map(
            (rows) => rows.map(_toEntity).toList(),
          );

  @override
  Future<Either<Failure, List<DoctorEntity>>> getDoctorsByPatient(int patientId) async {
    try {
      final rows = await _db.doctorDao.getDoctorsByPatient(patientId);
      return Right(rows.map(_toEntity).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> createDoctor(DoctorEntity doctor) async {
    try {
      final id = await _db.doctorDao.insertDoctor(
        DoctorsCompanion(
          uuid: Value(doctor.uuid.isEmpty ? const Uuid().v4() : doctor.uuid),
          patientId: Value(doctor.patientId),
          name: Value(doctor.name),
          specialization: Value(doctor.specialization),
          chamberAddress: Value(doctor.chamberAddress),
          phoneNumber: Value(doctor.phoneNumber),
          email: Value(doctor.email),
          notes: Value(doctor.notes),
        ),
      );
      return Right(id);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateDoctor(DoctorEntity doctor) async {
    try {
      final result = await _db.doctorDao.updateDoctor(
        DoctorsCompanion(
          id: Value(doctor.id!),
          uuid: Value(doctor.uuid),
          patientId: Value(doctor.patientId),
          name: Value(doctor.name),
          specialization: Value(doctor.specialization),
          chamberAddress: Value(doctor.chamberAddress),
          phoneNumber: Value(doctor.phoneNumber),
          email: Value(doctor.email),
          notes: Value(doctor.notes),
        ),
      );
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deleteDoctor(int id) async {
    try {
      return Right(await _db.doctorDao.deleteDoctor(id));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  DoctorEntity _toEntity(Doctor row) => DoctorEntity(
        id: row.id,
        uuid: row.uuid,
        patientId: row.patientId,
        name: row.name,
        specialization: row.specialization,
        chamberAddress: row.chamberAddress,
        phoneNumber: row.phoneNumber,
        email: row.email,
        notes: row.notes,
      );
}
