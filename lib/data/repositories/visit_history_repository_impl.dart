import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' show Value;

import '../../domain/entities/visit_history_entity.dart';
import '../../domain/repositories/visit_history_repository.dart';
import '../../core/errors/failures.dart';
import '../database/app_database.dart';

class VisitHistoryRepositoryImpl implements VisitHistoryRepository {
  final AppDatabase _db;
  const VisitHistoryRepositoryImpl(this._db);

  @override
  Stream<List<VisitHistoryEntity>> watchVisitsByPatient(int patientId) =>
      _db.visitHistoryDao
          .watchVisitsByPatient(patientId)
          .map((rows) => rows.map(_toEntity).toList());

  @override
  Future<Either<Failure, List<VisitHistoryEntity>>> getVisitsByPatient(
      int patientId) async {
    try {
      final rows = await _db.visitHistoryDao.watchVisitsByPatient(patientId).first;
      return Right(rows.map(_toEntity).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<VisitHistoryEntity>>> getVisitsByDoctor(
      int doctorId) async {
    try {
      final rows = await _db.visitHistoryDao.getVisitsByDoctor(doctorId);
      return Right(rows.map(_toEntity).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> createVisit(VisitHistoryEntity visit) async {
    try {
      final id = await _db.visitHistoryDao.insertVisit(
        VisitHistoriesCompanion(
          uuid: Value(visit.uuid.isEmpty ? const Uuid().v4() : visit.uuid),
          patientId: Value(visit.patientId),
          doctorId: Value(visit.doctorId),
          visitDate: Value(visit.visitDate),
          chiefComplaint: Value(visit.chiefComplaint),
          diagnosis: Value(visit.diagnosis),
          prescriptionNotes: Value(visit.prescriptionNotes),
          followUpInstructions: Value(visit.followUpInstructions),
          nextVisitDate: Value(visit.nextVisitDate),
        ),
      );
      return Right(id);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateVisit(VisitHistoryEntity visit) async {
    try {
      final result = await _db.visitHistoryDao.updateVisit(
        VisitHistoriesCompanion(
          id: Value(visit.id!),
          uuid: Value(visit.uuid),
          patientId: Value(visit.patientId),
          doctorId: Value(visit.doctorId),
          visitDate: Value(visit.visitDate),
          chiefComplaint: Value(visit.chiefComplaint),
          diagnosis: Value(visit.diagnosis),
          prescriptionNotes: Value(visit.prescriptionNotes),
          followUpInstructions: Value(visit.followUpInstructions),
          nextVisitDate: Value(visit.nextVisitDate),
        ),
      );
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deleteVisit(int id) async {
    try {
      return Right(await _db.visitHistoryDao.deleteVisit(id));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  VisitHistoryEntity _toEntity(VisitHistory row) => VisitHistoryEntity(
        id: row.id,
        uuid: row.uuid,
        patientId: row.patientId,
        doctorId: row.doctorId,
        visitDate: row.visitDate,
        chiefComplaint: row.chiefComplaint,
        diagnosis: row.diagnosis,
        prescriptionNotes: row.prescriptionNotes,
        followUpInstructions: row.followUpInstructions,
        nextVisitDate: row.nextVisitDate,
      );
}
