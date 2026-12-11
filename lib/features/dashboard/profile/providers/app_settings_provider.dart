import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

final appSettingsProvider =
    NotifierProvider<AppSettingsNotifier, AppSettings>(AppSettingsNotifier.new);

class AppSettings {
  const AppSettings({
    this.notifications = true,
    this.darkMode = false,
    this.autoSaveNotes = true,
    this.wifiOnly = true,
    this.dailyReminder = true,
    this.quizReminder = false,
    this.weeklyProgress = true,
    this.reminderHour = 20,
    this.reminderMinute = 0,
    this.reminderRepeat = 'Everyday',
    this.reminderSound = 'Default',
  });

  final bool notifications;
  final bool darkMode;
  final bool autoSaveNotes;
  final bool wifiOnly;
  final bool dailyReminder;
  final bool quizReminder;
  final bool weeklyProgress;
  final int reminderHour;
  final int reminderMinute;
  final String reminderRepeat;
  final String reminderSound;

  AppSettings copyWith({
    bool? notifications,
    bool? darkMode,
    bool? autoSaveNotes,
    bool? wifiOnly,
    bool? dailyReminder,
    bool? quizReminder,
    bool? weeklyProgress,
    int? reminderHour,
    int? reminderMinute,
    String? reminderRepeat,
    String? reminderSound,
  }) => AppSettings(
        notifications: notifications ?? this.notifications,
        darkMode: darkMode ?? this.darkMode,
        autoSaveNotes: autoSaveNotes ?? this.autoSaveNotes,
        wifiOnly: wifiOnly ?? this.wifiOnly,
        dailyReminder: dailyReminder ?? this.dailyReminder,
        quizReminder: quizReminder ?? this.quizReminder,
        weeklyProgress: weeklyProgress ?? this.weeklyProgress,
        reminderHour: reminderHour ?? this.reminderHour,
        reminderMinute: reminderMinute ?? this.reminderMinute,
        reminderRepeat: reminderRepeat ?? this.reminderRepeat,
        reminderSound: reminderSound ?? this.reminderSound,
      );

  Map<String, dynamic> toJson() => {
        'notifications': notifications,
        'darkMode': darkMode,
        'autoSaveNotes': autoSaveNotes,
        'wifiOnly': wifiOnly,
        'dailyReminder': dailyReminder,
        'quizReminder': quizReminder,
        'weeklyProgress': weeklyProgress,
        'reminderHour': reminderHour,
        'reminderMinute': reminderMinute,
        'reminderRepeat': reminderRepeat,
        'reminderSound': reminderSound,
      };
}

class AppSettingsNotifier extends Notifier<AppSettings> {
  bool _loaded = false;
  Future<void>? _loadFuture;

  @override
  AppSettings build() => const AppSettings();

  Future<void> load() {
    if (_loaded) return Future<void>.value();
    return _loadFuture ??= _loadFromDisk();
  }

  Future<void> _loadFromDisk() async {
    try {
      if (kIsWeb) return;
      final file = await _settingsFile();
      if (!await file.exists()) {
        _loaded = true;
        return;
      }
      final json = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      state = AppSettings(
        notifications: json['notifications'] as bool? ?? true,
        darkMode: json['darkMode'] as bool? ?? false,
        autoSaveNotes: json['autoSaveNotes'] as bool? ?? true,
        wifiOnly: json['wifiOnly'] as bool? ?? true,
        dailyReminder: json['dailyReminder'] as bool? ?? true,
        quizReminder: json['quizReminder'] as bool? ?? false,
        weeklyProgress: json['weeklyProgress'] as bool? ?? true,
        reminderHour: (json['reminderHour'] as num?)?.toInt() ?? 20,
        reminderMinute: (json['reminderMinute'] as num?)?.toInt() ?? 0,
        reminderRepeat: json['reminderRepeat'] as String? ?? 'Everyday',
        reminderSound: json['reminderSound'] as String? ?? 'Default',
      );
      _loaded = true;
    } catch (error) {
      debugPrint('Could not load app settings: $error');
    } finally {
      _loadFuture = null;
    }
  }

  Future<void> setDarkMode(bool value) async {
    await load();
    await _update(state.copyWith(darkMode: value));
  }

  Future<void> setNotifications(bool value) async {
    await load();
    await _update(state.copyWith(notifications: value));
  }

  Future<void> setAutoSaveNotes(bool value) async {
    await load();
    await _update(state.copyWith(autoSaveNotes: value));
  }

  Future<void> setWifiOnly(bool value) async {
    await load();
    await _update(state.copyWith(wifiOnly: value));
  }

  Future<void> updateReminders({
    bool? dailyReminder,
    bool? quizReminder,
    bool? weeklyProgress,
    int? reminderHour,
    int? reminderMinute,
    String? reminderRepeat,
    String? reminderSound,
  }) async {
    await load();
    await _update(state.copyWith(
      dailyReminder: dailyReminder,
      quizReminder: quizReminder,
      weeklyProgress: weeklyProgress,
      reminderHour: reminderHour,
      reminderMinute: reminderMinute,
      reminderRepeat: reminderRepeat,
      reminderSound: reminderSound,
    ));
  }

  Future<void> _update(AppSettings updated) async {
    state = updated;
    _loaded = true;
    if (kIsWeb) return;
    try {
      final file = await _settingsFile();
      await file.writeAsString(jsonEncode(state.toJson()), flush: true);
    } catch (error) {
      debugPrint('Could not save app settings: $error');
    }
  }

  Future<File> _settingsFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}${Platform.pathSeparator}studymate_settings.json');
  }
}
