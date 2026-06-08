import 'package:drift/drift.dart';

import 'patient_table.dart';
import 'medicine_table.dart';

class Alarms extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  IntColumn get patientId => integer().references(Patients, #id)();
  IntColumn get medicineId => integer().references(Medicines, #id)();
  TextColumn get mealTiming => text()(); // BeforeBreakfast, AfterBreakfast, BeforeLunch, AfterLunch, BeforeDinner, AfterDinner, Bedtime
  TextColumn get dosageAmount => text()(); // e.g. "1 tablet", "5ml"
  IntColumn get scheduledHour => integer()();
  IntColumn get scheduledMinute => integer()();
  TextColumn get repeatDays => text()(); // JSON: [1,2,3,4,5,6,7] — ISO weekday
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
