import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/medicine_table.dart';

part 'medicine_dao.g.dart';

@DriftAccessor(tables: [Medicines])
class MedicineDao extends DatabaseAccessor<AppDatabase> with _$MedicineDaoMixin {
  MedicineDao(super.db);

  Stream<List<Medicine>> watchAllMedicines() => select(medicines).watch();

  Future<List<Medicine>> getAllMedicines() => select(medicines).get();

  /// Bilingual search — matches English brand/generic name AND
  /// Bangla phonetic tokens stored in [searchTokens].
  /// e.g. query "নাপা" OR "napa" both hit the same row.
  Future<List<Medicine>> searchMedicines(String query) {
    final q = '%${query.toLowerCase()}%';
    return (select(medicines)
          ..where((t) =>
              t.brandName.lower().like(q) |
              t.genericName.lower().like(q) |
              t.searchTokens.lower().like(q)))
        .get();
  }

  Future<List<Medicine>> getMedicinesByManufacturer(String manufacturer) =>
      (select(medicines)
            ..where((t) => t.manufacturer.equals(manufacturer)))
          .get();

  Future<int> insertMedicine(MedicinesCompanion entry) =>
      into(medicines).insert(entry);

  Future<int> insertAllMedicines(List<MedicinesCompanion> entries) async {
    var count = 0;
    await batch((b) {
      b.insertAllOnConflictUpdate(medicines, entries);
      count = entries.length;
    });
    return count;
  }

  Future<bool> updateMedicine(MedicinesCompanion entry) =>
      update(medicines).replace(entry);

  Future<int> deleteMedicine(int id) =>
      (delete(medicines)..where((t) => t.id.equals(id))).go();
}
