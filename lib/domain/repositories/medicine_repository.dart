import 'package:dartz/dartz.dart';

import '../entities/medicine_entity.dart';
import '../../core/errors/failures.dart';

abstract class MedicineRepository {
  Stream<List<MedicineEntity>> watchAllMedicines();
  Future<Either<Failure, List<MedicineEntity>>> getAllMedicines();
  Future<Either<Failure, List<MedicineEntity>>> searchMedicines(String query);
  Future<Either<Failure, List<MedicineEntity>>> getMedicinesByManufacturer(String manufacturer);
  Future<Either<Failure, int>> createMedicine(MedicineEntity medicine);
  Future<Either<Failure, int>> seedMedicinesFromJson(List<Map<String, dynamic>> jsonList);
  Future<Either<Failure, bool>> updateMedicine(MedicineEntity medicine);
  Future<Either<Failure, int>> deleteMedicine(int id);
}
