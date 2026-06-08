import 'package:drift/drift.dart';

import 'doctor_table.dart';
import 'patient_table.dart';

class VisitHistories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  IntColumn get patientId => integer().references(Patients, #id)();
  IntColumn get doctorId => integer().references(Doctors, #id)();
  DateTimeColumn get visitDate => dateTime()();
  TextColumn get chiefComplaint => text().nullable()();
  TextColumn get diagnosis => text().nullable()();
  TextColumn get prescriptionNotes => text().nullable()(); // free-text or JSON
  TextColumn get followUpInstructions => text().nullable()();
  DateTimeColumn get nextVisitDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
