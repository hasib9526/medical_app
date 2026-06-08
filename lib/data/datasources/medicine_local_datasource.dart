import 'dart:convert';
import 'package:flutter/services.dart';

import '../database/app_database.dart';
import '../../domain/usecases/medicine/medicine_usecases.dart';

/// Seeds the medicine database from assets/data/medicines.json
/// only on first launch (when table is empty).
Future<void> seedMedicinesIfEmpty(
  AppDatabase db,
  SeedMedicinesUseCase seedUseCase,
) async {
  final existing = await db.medicineDao.getAllMedicines();
  if (existing.isNotEmpty) return;

  final jsonStr =
      await rootBundle.loadString('assets/data/medicines.json');
  final List<dynamic> raw = jsonDecode(jsonStr);
  final list = raw.cast<Map<String, dynamic>>();

  await seedUseCase(list);
}
