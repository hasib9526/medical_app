import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/alarm_table.dart';

part 'alarm_dao.g.dart';

@DriftAccessor(tables: [Alarms])
class AlarmDao extends DatabaseAccessor<AppDatabase> with _$AlarmDaoMixin {
  AlarmDao(super.db);

  Stream<List<Alarm>> watchAlarmsByPatient(int patientId) =>
      (select(alarms)..where((t) => t.patientId.equals(patientId))).watch();

  Future<List<Alarm>> getActiveAlarms() =>
      (select(alarms)..where((t) => t.isActive.equals(true))).get();

  Future<List<Alarm>> getAlarmsByPatient(int patientId) =>
      (select(alarms)..where((t) => t.patientId.equals(patientId))).get();

  Future<int> insertAlarm(AlarmsCompanion entry) =>
      into(alarms).insert(entry);

  Future<bool> updateAlarm(AlarmsCompanion entry) =>
      update(alarms).replace(entry);

  Future<int> toggleAlarm(int id, bool isActive) =>
      (update(alarms)..where((t) => t.id.equals(id)))
          .write(AlarmsCompanion(isActive: Value(isActive)));

  Future<int> deleteAlarm(int id) =>
      (delete(alarms)..where((t) => t.id.equals(id))).go();
}
