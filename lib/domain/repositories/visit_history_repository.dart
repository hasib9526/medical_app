import 'package:dartz/dartz.dart';

import '../entities/visit_history_entity.dart';
import '../../core/errors/failures.dart';

abstract class VisitHistoryRepository {
  Stream<List<VisitHistoryEntity>> watchVisitsByPatient(int patientId);
  Future<Either<Failure, List<VisitHistoryEntity>>> getVisitsByPatient(int patientId);
  Future<Either<Failure, List<VisitHistoryEntity>>> getVisitsByDoctor(int doctorId);
  Future<Either<Failure, int>> createVisit(VisitHistoryEntity visit);
  Future<Either<Failure, bool>> updateVisit(VisitHistoryEntity visit);
  Future<Either<Failure, int>> deleteVisit(int id);
}
