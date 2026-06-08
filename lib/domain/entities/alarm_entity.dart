import 'package:equatable/equatable.dart';

enum MealTiming {
  beforeBreakfast,
  afterBreakfast,
  beforeLunch,
  afterLunch,
  beforeDinner,
  afterDinner,
  bedtime,
}

class AlarmEntity extends Equatable {
  final int? id;
  final String uuid;
  final int patientId;
  final int medicineId;
  final MealTiming mealTiming;
  final String dosageAmount;
  final int scheduledHour;
  final int scheduledMinute;
  final List<int> repeatDays; // 1=Mon … 7=Sun (ISO weekday)
  final bool isActive;
  final String? notes;
  final DateTime startDate;
  final DateTime? endDate;

  const AlarmEntity({
    this.id,
    required this.uuid,
    required this.patientId,
    required this.medicineId,
    required this.mealTiming,
    required this.dosageAmount,
    required this.scheduledHour,
    required this.scheduledMinute,
    required this.repeatDays,
    this.isActive = true,
    this.notes,
    required this.startDate,
    this.endDate,
  });

  @override
  List<Object?> get props =>
      [id, uuid, patientId, medicineId, mealTiming, scheduledHour, scheduledMinute];
}
