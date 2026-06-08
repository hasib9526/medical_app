import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/doctor_table.dart';

part 'doctor_dao.g.dart';

@DriftAccessor(tables: [Doctors])
class DoctorDao extends DatabaseAccessor<AppDatabase> with _$DoctorDaoMixin {
  DoctorDao(super.db);

  Stream<List<Doctor>> watchDoctorsByPatient(int patientId) =>
      (select(doctors)..where((t) => t.patientId.equals(patientId))).watch();

  Future<List<Doctor>> getDoctorsByPatient(int patientId) =>
      (select(doctors)..where((t) => t.patientId.equals(patientId))).get();

  Future<int> insertDoctor(DoctorsCompanion entry) =>
      into(doctors).insert(entry);

  Future<bool> updateDoctor(DoctorsCompanion entry) =>
      update(doctors).replace(entry);

  Future<int> deleteDoctor(int id) =>
      (delete(doctors)..where((t) => t.id.equals(id))).go();
}
