import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/visit_history_table.dart';

part 'visit_history_dao.g.dart';

@DriftAccessor(tables: [VisitHistories])
class VisitHistoryDao extends DatabaseAccessor<AppDatabase>
    with _$VisitHistoryDaoMixin {
  VisitHistoryDao(super.db);

  Stream<List<VisitHistory>> watchVisitsByPatient(int patientId) =>
      (select(visitHistories)
            ..where((t) => t.patientId.equals(patientId))
            ..orderBy([(t) => OrderingTerm.desc(t.visitDate)]))
          .watch();

  Future<List<VisitHistory>> getVisitsByDoctor(int doctorId) =>
      (select(visitHistories)
            ..where((t) => t.doctorId.equals(doctorId))
            ..orderBy([(t) => OrderingTerm.desc(t.visitDate)]))
          .get();

  Future<int> insertVisit(VisitHistoriesCompanion entry) =>
      into(visitHistories).insert(entry);

  Future<bool> updateVisit(VisitHistoriesCompanion entry) =>
      update(visitHistories).replace(entry);

  Future<int> deleteVisit(int id) =>
      (delete(visitHistories)..where((t) => t.id.equals(id))).go();
}
