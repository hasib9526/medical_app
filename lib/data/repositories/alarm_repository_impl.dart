import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' show Value;

import '../../domain/entities/alarm_entity.dart';
import '../../domain/repositories/alarm_repository.dart';
import '../../core/errors/failures.dart';
import '../database/app_database.dart';

class AlarmRepositoryImpl implements AlarmRepository {
  final AppDatabase _db;
  const AlarmRepositoryImpl(this._db);

  @override
  Stream<List<AlarmEntity>> watchAlarmsByPatient(int patientId) =>
      _db.alarmDao.watchAlarmsByPatient(patientId).map(
            (rows) => rows.map(_toEntity).toList(),
          );

  @override
  Future<Either<Failure, List<AlarmEntity>>> getActiveAlarms() async {
    try {
      final rows = await _db.alarmDao.getActiveAlarms();
      return Right(rows.map(_toEntity).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<AlarmEntity>>> getAlarmsByPatient(int patientId) async {
    try {
      final rows = await _db.alarmDao.getAlarmsByPatient(patientId);
      return Right(rows.map(_toEntity).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> createAlarm(AlarmEntity alarm) async {
    try {
      final id = await _db.alarmDao.insertAlarm(
        AlarmsCompanion(
          uuid: Value(alarm.uuid.isEmpty ? const Uuid().v4() : alarm.uuid),
          patientId: Value(alarm.patientId),
          medicineId: Value(alarm.medicineId),
          mealTiming: Value(alarm.mealTiming.name),
          dosageAmount: Value(alarm.dosageAmount),
          scheduledHour: Value(alarm.scheduledHour),
          scheduledMinute: Value(alarm.scheduledMinute),
          repeatDays: Value(jsonEncode(alarm.repeatDays)),
          isActive: Value(alarm.isActive),
          notes: Value(alarm.notes),
          startDate: Value(alarm.startDate),
          endDate: Value(alarm.endDate),
        ),
      );
      return Right(id);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateAlarm(AlarmEntity alarm) async {
    try {
      final result = await _db.alarmDao.updateAlarm(
        AlarmsCompanion(
          id: Value(alarm.id!),
          uuid: Value(alarm.uuid),
          patientId: Value(alarm.patientId),
          medicineId: Value(alarm.medicineId),
          mealTiming: Value(alarm.mealTiming.name),
          dosageAmount: Value(alarm.dosageAmount),
          scheduledHour: Value(alarm.scheduledHour),
          scheduledMinute: Value(alarm.scheduledMinute),
          repeatDays: Value(jsonEncode(alarm.repeatDays)),
          isActive: Value(alarm.isActive),
          notes: Value(alarm.notes),
          startDate: Value(alarm.startDate),
          endDate: Value(alarm.endDate),
        ),
      );
      return Right(result);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> toggleAlarm(int id, bool isActive) async {
    try {
      final count = await _db.alarmDao.toggleAlarm(id, isActive);
      return Right(count);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deleteAlarm(int id) async {
    try {
      return Right(await _db.alarmDao.deleteAlarm(id));
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  AlarmEntity _toEntity(Alarm row) => AlarmEntity(
        id: row.id,
        uuid: row.uuid,
        patientId: row.patientId,
        medicineId: row.medicineId,
        mealTiming: MealTiming.values.byName(row.mealTiming),
        dosageAmount: row.dosageAmount,
        scheduledHour: row.scheduledHour,
        scheduledMinute: row.scheduledMinute,
        repeatDays: List<int>.from(jsonDecode(row.repeatDays)),
        isActive: row.isActive,
        notes: row.notes,
        startDate: row.startDate,
        endDate: row.endDate,
      );
}
