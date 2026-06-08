import 'package:drift/drift.dart';

class Patients extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  TextColumn get name => text()();
  TextColumn get profileLabel => text()(); // e.g. "Self", "Mother", "Father"
  IntColumn get age => integer()();
  TextColumn get bloodGroup => text().nullable()(); // A+, B-, O+, AB+
  TextColumn get allergies => text().nullable()(); // JSON-encoded list
  TextColumn get ongoingPrescriptions => text().nullable()(); // JSON-encoded list
  TextColumn get photoPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
