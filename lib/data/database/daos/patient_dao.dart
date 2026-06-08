import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/patient_table.dart';

part 'patient_dao.g.dart';

@DriftAccessor(tables: [Patients])
class PatientDao extends DatabaseAccessor<AppDatabase> with _$PatientDaoMixin {
  PatientDao(super.db);

  Stream<List<Patient>> watchAllPatients() => select(patients).watch();

  Future<List<Patient>> getAllPatients() => select(patients).get();

  Future<Patient?> getPatientById(int id) =>
      (select(patients)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> insertPatient(PatientsCompanion entry) =>
      into(patients).insert(entry);

  Future<bool> updatePatient(PatientsCompanion entry) =>
      update(patients).replace(entry);

  Future<int> deletePatient(int id) =>
      (delete(patients)..where((t) => t.id.equals(id))).go();
}
