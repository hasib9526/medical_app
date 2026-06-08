import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/injection.dart';
import '../../../domain/entities/alarm_entity.dart';
import '../../../domain/entities/patient_entity.dart';
import '../../../domain/usecases/alarm/get_alarms_usecase.dart';
import '../../../domain/usecases/patient/patient_usecases.dart';

// ── Selected date for calendar strip ─────────────────────────────────────────
final selectedDateProvider = StateProvider<DateTime>((ref) => DateTime.now());

// ── Active patient (first patient or null) ────────────────────────────────────
final activePatientProvider = StreamProvider<PatientEntity?>((ref) {
  return sl<GetAllPatientsUseCase>().watch().map(
        (list) => list.isNotEmpty ? list.first : null,
      );
});

// ── Today's alarms grouped as timeline slots ──────────────────────────────────
final todayAlarmsProvider =
    StreamProvider<List<AlarmTimelineSlot>>((ref) {
  final patientAsync = ref.watch(activePatientProvider);
  final patient = patientAsync.asData?.value;
  if (patient == null) return Stream.value([]);

  return sl<GetAlarmsByPatientUseCase>().watch(patient.id!).map((alarms) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Filter to alarms active today
    final todayWeekday = now.weekday; // 1=Mon…7=Sun
    final active = alarms.where((a) {
      if (!a.isActive) return false;
      final startDay = DateTime(a.startDate.year, a.startDate.month, a.startDate.day);
      if (startDay.isAfter(today)) return false;
      if (a.endDate != null && a.endDate!.isBefore(today)) return false;
      return a.repeatDays.contains(todayWeekday);
    }).toList();

    // Sort by time
    active.sort((a, b) {
      final aMin = a.scheduledHour * 60 + a.scheduledMinute;
      final bMin = b.scheduledHour * 60 + b.scheduledMinute;
      return aMin.compareTo(bMin);
    });

    // Group into Morning / Afternoon / Evening slots
    return _groupIntoSlots(active, now);
  });
});

List<AlarmTimelineSlot> _groupIntoSlots(
    List<AlarmEntity> alarms, DateTime now) {
  final morning = alarms.where((a) => a.scheduledHour < 12).toList();
  final afternoon =
      alarms.where((a) => a.scheduledHour >= 12 && a.scheduledHour < 17).toList();
  final evening = alarms.where((a) => a.scheduledHour >= 17).toList();

  final slots = <AlarmTimelineSlot>[];
  if (morning.isNotEmpty) {
    slots.add(AlarmTimelineSlot(
        label: 'Morning', icon: '🌅', alarms: morning, now: now));
  }
  if (afternoon.isNotEmpty) {
    slots.add(AlarmTimelineSlot(
        label: 'Afternoon', icon: '☀️', alarms: afternoon, now: now));
  }
  if (evening.isNotEmpty) {
    slots.add(AlarmTimelineSlot(
        label: 'Evening', icon: '🌙', alarms: evening, now: now));
  }
  return slots;
}

// ── Compliance percentage (mock — in a real app derived from alarm logs) ───────
final complianceProvider = Provider<double>((ref) => 0.75);

// ── Data model for one timeline slot ─────────────────────────────────────────
class AlarmTimelineSlot {
  final String label;
  final String icon;
  final List<AlarmEntity> alarms;
  final DateTime now;

  const AlarmTimelineSlot({
    required this.label,
    required this.icon,
    required this.alarms,
    required this.now,
  });

  bool get isPast {
    if (alarms.isEmpty) return false;
    final last = alarms.last;
    final slotTime = DateTime(
        now.year, now.month, now.day, last.scheduledHour, last.scheduledMinute);
    return slotTime.isBefore(now);
  }

  bool get isCurrent {
    if (alarms.isEmpty) return false;
    final first = alarms.first;
    final last = alarms.last;
    final start = DateTime(now.year, now.month, now.day,
        first.scheduledHour, first.scheduledMinute);
    final end = DateTime(now.year, now.month, now.day,
        last.scheduledHour, last.scheduledMinute);
    return now.isAfter(start.subtract(const Duration(minutes: 30))) &&
        now.isBefore(end.add(const Duration(hours: 1)));
  }
}
