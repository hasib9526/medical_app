import 'package:drift/drift.dart';

class Medicines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().unique()();
  TextColumn get brandName => text()();
  TextColumn get genericName => text()();
  TextColumn get manufacturer => text()(); // Square, Beximco, Incepta, Opsonin
  TextColumn get strength => text()(); // e.g. "500mg", "20mg"
  TextColumn get form => text()(); // Tablet, Capsule, Syrup, Injection
  TextColumn get indications => text()(); // JSON-encoded list
  TextColumn get sideEffects => text()(); // JSON-encoded list
  TextColumn get contraindications => text()(); // JSON-encoded list
  TextColumn get adultDosage => text()();
  TextColumn get childDosage => text().nullable()();
  TextColumn get fdaPregnancyCategory => text().nullable()(); // A, B, C, D, X
  TextColumn get storageInstructions => text().nullable()();
  BoolColumn get isOtc => boolean().withDefault(const Constant(false))();
  // Bilingual FTS token: "napa নাপা paracetamol" — searched via LIKE
  TextColumn get searchTokens => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
