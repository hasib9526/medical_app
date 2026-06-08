import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/alarm_table.dart';
import 'tables/doctor_table.dart';
import 'tables/medicine_table.dart';
import 'tables/patient_table.dart';
import 'tables/visit_history_table.dart';
import 'daos/alarm_dao.dart';
import 'daos/doctor_dao.dart';
import 'daos/medicine_dao.dart';
import 'daos/patient_dao.dart';
import 'daos/visit_history_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Patients, Doctors, Medicines, Alarms, VisitHistories],
  daos: [PatientDao, DoctorDao, MedicineDao, AlarmDao, VisitHistoryDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            // v2: added searchTokens column for bilingual Bangla+English search.
            // Using raw SQL because addColumn requires a generated column reference
            // which is only available after build_runner completes.
            await customStatement(
              'ALTER TABLE medicines ADD COLUMN search_tokens TEXT NOT NULL DEFAULT ""',
            );
          }
        },
      );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'medremind_db');
  }
}
