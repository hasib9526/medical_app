import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' show Value;

import '../../domain/entities/medicine_entity.dart';
import '../../domain/repositories/medicine_repository.dart';
import '../../core/errors/failures.dart';
import '../database/app_database.dart';

class MedicineRepositoryImpl implements MedicineRepository {
  final AppDatabase _db;
  const MedicineRepositoryImpl(this._db);

  @override
  Stream<List<MedicineEntity>> watchAllMedicines() =>
      _db.medicineDao.watchAllMedicines().map((r) => r.map(_toEntity).toList());

  @override
  Future<Either<Failure, List<MedicineEntity>>> getAllMedicines() async {
    try {
      final rows = await _db.medicineDao.getAllMedicines();
      return Right(rows.map(_toEntity).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MedicineEntity>>> searchMedicines(String query) async {
    try {
      final rows = await _db.medicineDao.searchMedicines(query);
      return Right(rows.map(_toEntity).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MedicineEntity>>> getMedicinesByManufacturer(
      String manufacturer) async {
    try {
      final rows = await _db.medicineDao.getMedicinesByManufacturer(manufacturer);
      return Right(rows.map(_toEntity).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> createMedicine(MedicineEntity medicine) async {
    try {
      final id = await _db.medicineDao.insertMedicine(_toCompanion(medicine));
      return Right(id);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> seedMedicinesFromJson(
      List<Map<String, dynamic>> jsonList) async {
    try {
      final companions = jsonList.map(_fromJson).toList();
      final count = await _db.medicineDao.insertAllMedicines(companions);
      return Right(count);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateMedicine(MedicineEntity medicine) async {
    try {
      final result = await _db.medicineDao.updateMedicine(_toCompanion(medicine));
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deleteMedicine(int id) async {
    try {
      return Right(await _db.medicineDao.deleteMedicine(id));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  MedicineEntity _toEntity(Medicine row) => MedicineEntity(
        id: row.id,
        uuid: row.uuid,
        brandName: row.brandName,
        genericName: row.genericName,
        manufacturer: row.manufacturer,
        strength: row.strength,
        form: row.form,
        indications: List<String>.from(jsonDecode(row.indications)),
        sideEffects: List<String>.from(jsonDecode(row.sideEffects)),
        contraindications: List<String>.from(jsonDecode(row.contraindications)),
        adultDosage: row.adultDosage,
        childDosage: row.childDosage,
        fdaPregnancyCategory: row.fdaPregnancyCategory,
        storageInstructions: row.storageInstructions,
        isOtc: row.isOtc,
        searchTokens: row.searchTokens,
      );

  MedicinesCompanion _toCompanion(MedicineEntity m) => MedicinesCompanion(
        uuid: Value(m.uuid.isEmpty ? const Uuid().v4() : m.uuid),
        brandName: Value(m.brandName),
        genericName: Value(m.genericName),
        manufacturer: Value(m.manufacturer),
        strength: Value(m.strength),
        form: Value(m.form),
        indications: Value(jsonEncode(m.indications)),
        sideEffects: Value(jsonEncode(m.sideEffects)),
        contraindications: Value(jsonEncode(m.contraindications)),
        adultDosage: Value(m.adultDosage),
        childDosage: Value(m.childDosage),
        fdaPregnancyCategory: Value(m.fdaPregnancyCategory),
        storageInstructions: Value(m.storageInstructions),
        isOtc: Value(m.isOtc),
        searchTokens: Value(m.searchTokens),
      );

  MedicinesCompanion _fromJson(Map<String, dynamic> j) => MedicinesCompanion(
        uuid: Value(j['uuid'] as String? ?? const Uuid().v4()),
        brandName: Value(j['brand_name'] as String),
        genericName: Value(j['generic_name'] as String),
        manufacturer: Value(j['manufacturer'] as String),
        strength: Value(j['strength'] as String),
        form: Value(j['form'] as String),
        indications: Value(jsonEncode(j['indications'])),
        sideEffects: Value(jsonEncode(j['side_effects'])),
        contraindications: Value(jsonEncode(j['contraindications'])),
        adultDosage: Value(j['adult_dosage'] as String),
        childDosage: Value(j['child_dosage'] as String?),
        fdaPregnancyCategory: Value(j['fda_pregnancy_category'] as String?),
        storageInstructions: Value(j['storage_instructions'] as String?),
        isOtc: Value(j['is_otc'] as bool? ?? false),
        // Bilingual tokens: space-separated English + Bangla phonetic terms
        searchTokens: Value(j['search_tokens'] as String? ?? ''),
      );
}
