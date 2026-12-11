import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:studymate_ai/features/dashboard/profile/providers/app_settings_provider.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:timezone/timezone.dart' as timezone;

class ReminderNotificationService {
  ReminderNotificationService._();

  static final ReminderNotificationService instance =
      ReminderNotificationService._();

  static const _dailyBaseId = 100;
  static const _quizBaseId = 200;
  static const _weeklyId = 300;
  static const _channelId = 'study_reminders';
  static const _silentChannelId = 'study_reminders_silent';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  Future<void>? _initialization;

  Future<void> initialize() =>
      _initialization ??= _initialize();

  Future<void> _initialize() async {
    timezone_data.initializeTimeZones();
    if (kIsWeb) return;
    final localTimezone = await FlutterTimezone.getLocalTimezone();
    timezone.setLocalLocation(timezone.getLocation(localTimezone.identifier));

    await _plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
  }

  Future<bool> requestPermission() async {
    if (kIsWeb) return false;
    await initialize();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      final notificationsGranted =
          await android.requestNotificationsPermission() ?? false;
      if (!notificationsGranted) return false;
      return await android.requestExactAlarmsPermission() ?? false;
    }

    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (ios != null) {
      return await ios.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
    }
    return true;
  }

  Future<void> sync(AppSettings settings) async {
    if (kIsWeb) return;
    await initialize();
    await _cancelReminderNotifications();
    if (!settings.notifications) return;

    final details = _details(settings.reminderSound != 'Silent');
    if (settings.dailyReminder) {
      await _scheduleByRepeat(
        id: _dailyBaseId,
        title: 'Time to study',
        body: 'Take a few minutes to review your lecture notes.',
        settings: settings,
        details: details,
      );
    }
    if (settings.quizReminder) {
      await _scheduleByRepeat(
        id: _quizBaseId,
        title: 'Quiz time',
        body: 'Practice what you have learned with a quick quiz.',
        settings: settings,
        details: details,
      );
    }
    if (settings.weeklyProgress) {
      final now = DateTime.now();
      final nextMonday = _nextDateTimeForWeekday(
        now,
        DateTime.monday,
        settings.reminderHour,
        settings.reminderMinute,
      );
      await _plugin.zonedSchedule(
        _weeklyId,
        'Your weekly study progress',
        'Take a moment to review your study progress this week.',
        _asTimezoneDate(nextMonday),
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      );
    }
  }

  Future<void> _scheduleByRepeat({
    required int id,
    required String title,
    required String body,
    required AppSettings settings,
    required NotificationDetails details,
  }) async {
    final now = DateTime.now();
    final weekdays = switch (settings.reminderRepeat) {
      'Weekdays' => const [
          DateTime.monday,
          DateTime.tuesday,
          DateTime.wednesday,
          DateTime.thursday,
          DateTime.friday,
        ],
      'Weekends' => const [DateTime.saturday, DateTime.sunday],
      _ => const <int>[],
    };

    if (weekdays.isEmpty) {
      await _plugin.zonedSchedule(
        id,
        title,
        body,
        _asTimezoneDate(_nextDateTimeForTime(
          now,
          settings.reminderHour,
          settings.reminderMinute,
        )),
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
      return;
    }

    for (var index = 0; index < weekdays.length; index++) {
      final weekday = weekdays[index];
      await _plugin.zonedSchedule(
        id + index,
        title,
        body,
        _asTimezoneDate(_nextDateTimeForWeekday(
          now,
          weekday,
          settings.reminderHour,
          settings.reminderMinute,
        )),
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      );
    }
  }

  NotificationDetails _details(bool playSound) => NotificationDetails(
        android: AndroidNotificationDetails(
          playSound ? _channelId : _silentChannelId,
          playSound ? 'Study reminders' : 'Silent study reminders',
          channelDescription: 'Scheduled study and quiz reminders',
          importance: Importance.high,
          priority: Priority.high,
          playSound: playSound,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: playSound,
        ),
      );

  Future<void> _cancelReminderNotifications() async {
    for (var id = _dailyBaseId; id < _dailyBaseId + 7; id++) {
      await _plugin.cancel(id);
    }
    for (var id = _quizBaseId; id < _quizBaseId + 7; id++) {
      await _plugin.cancel(id);
    }
    await _plugin.cancel(_weeklyId);
  }

  DateTime _nextDateTimeForTime(DateTime now, int hour, int minute) {
    var next = DateTime(now.year, now.month, now.day, hour, minute);
    if (!next.isAfter(now)) next = next.add(const Duration(days: 1));
    return next;
  }

  DateTime _nextDateTimeForWeekday(
    DateTime now,
    int weekday,
    int hour,
    int minute,
  ) {
    var next = DateTime(now.year, now.month, now.day, hour, minute);
    while (next.weekday != weekday || !next.isAfter(now)) {
      next = next.add(const Duration(days: 1));
    }
    return next;
  }

  timezone.TZDateTime _asTimezoneDate(DateTime dateTime) =>
      timezone.TZDateTime.from(dateTime, timezone.local);
}
