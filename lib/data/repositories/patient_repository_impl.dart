import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/patient_entity.dart';
import '../../domain/repositories/patient_repository.dart';
import '../../core/errors/failures.dart';
import '../database/app_database.dart';
import 'package:drift/drift.dart' show Value;

class PatientRepositoryImpl implements PatientRepository {
  final AppDatabase _db;
  const PatientRepositoryImpl(this._db);

  @override
  Stream<List<PatientEntity>> watchAllPatients() =>
      _db.patientDao.watchAllPatients().map(
            (rows) => rows.map(_toEntity).toList(),
          );

  @override
  Future<Either<Failure, List<PatientEntity>>> getAllPatients() async {
    try {
      final rows = await _db.patientDao.getAllPatients();
      return Right(rows.map(_toEntity).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PatientEntity?>> getPatientById(int id) async {
    try {
      final row = await _db.patientDao.getPatientById(id);
      return Right(row != null ? _toEntity(row) : null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> createPatient(PatientEntity patient) async {
    try {
      final id = await _db.patientDao.insertPatient(
        PatientsCompanion(
          uuid: Value(patient.uuid.isEmpty ? const Uuid().v4() : patient.uuid),
          name: Value(patient.name),
          profileLabel: Value(patient.profileLabel),
          age: Value(patient.age),
          bloodGroup: Value(patient.bloodGroup),
          allergies: Value(jsonEncode(patient.allergies)),
          ongoingPrescriptions: Value(jsonEncode(patient.ongoingPrescriptions)),
          photoPath: Value(patient.photoPath),
        ),
      );
      return Right(id);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updatePatient(PatientEntity patient) async {
    try {
      final result = await _db.patientDao.updatePatient(
        PatientsCompanion(
          id: Value(patient.id!),
          uuid: Value(patient.uuid),
          name: Value(patient.name),
          profileLabel: Value(patient.profileLabel),
          age: Value(patient.age),
          bloodGroup: Value(patient.bloodGroup),
          allergies: Value(jsonEncode(patient.allergies)),
          ongoingPrescriptions: Value(jsonEncode(patient.ongoingPrescriptions)),
          photoPath: Value(patient.photoPath),
        ),
      );
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deletePatient(int id) async {
    try {
      final count = await _db.patientDao.deletePatient(id);
      return Right(count);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  PatientEntity _toEntity(Patient row) => PatientEntity(
        id: row.id,
        uuid: row.uuid,
        name: row.name,
        profileLabel: row.profileLabel,
        age: row.age,
        bloodGroup: row.bloodGroup,
        allergies: row.allergies != null
            ? List<String>.from(jsonDecode(row.allergies!))
            : [],
        ongoingPrescriptions: row.ongoingPrescriptions != null
            ? List<String>.from(jsonDecode(row.ongoingPrescriptions!))
            : [],
        photoPath: row.photoPath,
      );
}
