import 'package:workmanager/workmanager.dart';

import '../../domain/entities/alarm_entity.dart';
import '../notification/notification_service.dart';

const _alarmTaskPrefix = 'medremind_alarm_';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    if (taskName.startsWith(_alarmTaskPrefix) && inputData != null) {
      await NotificationService().initialize();
      await NotificationService().scheduleAlarm(
        id: inputData['notificationId'] as int,
        title: inputData['title'] as String,
        body: inputData['body'] as String,
        scheduledDate: DateTime.fromMillisecondsSinceEpoch(
            inputData['scheduledMs'] as int),
        payload: inputData['payload'] as String?,
      );
    }
    return true;
  });
}

class AlarmSchedulerService {
  final NotificationService _notificationService;

  AlarmSchedulerService(this._notificationService);

  Future<void> initialize() async {
    await Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
  }

  Future<void> scheduleAlarm(AlarmEntity alarm, String medicineName) async {
    for (final day in alarm.repeatDays) {
      final notificationId = _notificationIdFor(alarm.id!, day);
      final title = 'Time for $medicineName';
      final body = '${alarm.dosageAmount} — ${_mealTimingLabel(alarm.mealTiming)}';

      await _notificationService.scheduleWeeklyAlarm(
        id: notificationId,
        title: title,
        body: body,
        weekday: day,
        hour: alarm.scheduledHour,
        minute: alarm.scheduledMinute,
        payload: alarm.uuid,
      );
    }
  }

  Future<void> cancelAlarm(AlarmEntity alarm) async {
    for (final day in alarm.repeatDays) {
      await _notificationService.cancelAlarm(_notificationIdFor(alarm.id!, day));
    }
  }

  Future<void> cancelAllAlarms() => _notificationService.cancelAllAlarms();

  int _notificationIdFor(int alarmId, int weekday) => alarmId * 10 + weekday;

  String _mealTimingLabel(MealTiming timing) => switch (timing) {
        MealTiming.beforeBreakfast => 'Before Breakfast',
        MealTiming.afterBreakfast => 'After Breakfast',
        MealTiming.beforeLunch => 'Before Lunch',
        MealTiming.afterLunch => 'After Lunch',
        MealTiming.beforeDinner => 'Before Dinner',
        MealTiming.afterDinner => 'After Dinner',
        MealTiming.bedtime => 'Bedtime',
      };
}
