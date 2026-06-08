import 'package:dartz/dartz.dart';

import '../../entities/medicine_entity.dart';
import '../../repositories/medicine_repository.dart';
import '../../../core/errors/failures.dart';

class SearchMedicinesUseCase {
  final MedicineRepository _repository;
  const SearchMedicinesUseCase(this._repository);

  Future<Either<Failure, List<MedicineEntity>>> call(String query) =>
      _repository.searchMedicines(query);
}

class GetAllMedicinesUseCase {
  final MedicineRepository _repository;
  const GetAllMedicinesUseCase(this._repository);

  Future<Either<Failure, List<MedicineEntity>>> call() =>
      _repository.getAllMedicines();
}

class SeedMedicinesUseCase {
  final MedicineRepository _repository;
  const SeedMedicinesUseCase(this._repository);

  Future<Either<Failure, int>> call(List<Map<String, dynamic>> jsonList) =>
      _repository.seedMedicinesFromJson(jsonList);
}
