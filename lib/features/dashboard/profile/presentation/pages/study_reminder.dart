import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/settings_card.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/settings_section_tile.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/settings_switch_tile.dart';
import 'package:studymate_ai/features/dashboard/profile/providers/app_settings_provider.dart';
import 'package:studymate_ai/features/dashboard/profile/services/reminder_notification_service.dart';

class StudyRemindersScreen extends ConsumerStatefulWidget {
  const StudyRemindersScreen({super.key});

  @override
  ConsumerState<StudyRemindersScreen> createState() =>
      _StudyRemindersScreenState();
}

class _StudyRemindersScreenState extends ConsumerState<StudyRemindersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_requestPermissionAndSync());
    });
  }

  Future<void> _requestPermissionAndSync() async {
    try {
      await ref.read(appSettingsProvider.notifier).load();
      final settings = ref.read(appSettingsProvider);
      if (!settings.notifications ||
          (!settings.dailyReminder &&
              !settings.quizReminder &&
              !settings.weeklyProgress)) {
        return;
      }

      final granted =
          await ReminderNotificationService.instance.requestPermission();
      if (!mounted) return;
      if (granted) {
        await ReminderNotificationService.instance.sync(settings);
      } else {
        _showMessage(
          'Allow notifications and scheduled alarms in device settings to receive reminders.',
        );
      }
    } catch (error) {
      _showMessage('Could not set up reminders: $error');
    }
  }

  Future<void> _saveReminders({
    bool? dailyReminder,
    bool? quizReminder,
    bool? weeklyProgress,
    int? reminderHour,
    int? reminderMinute,
    String? reminderRepeat,
    String? reminderSound,
  }) async {
    try {
      await ref.read(appSettingsProvider.notifier).load();
      final current = ref.read(appSettingsProvider);
      if (current.notifications) {
        final granted =
            await ReminderNotificationService.instance.requestPermission();
        if (!granted) {
          _showMessage(
            'Allow notifications and scheduled alarms in device settings to receive reminders.',
          );
          return;
        }
      }

      await ref.read(appSettingsProvider.notifier).updateReminders(
            dailyReminder: dailyReminder,
            quizReminder: quizReminder,
            weeklyProgress: weeklyProgress,
            reminderHour: reminderHour,
            reminderMinute: reminderMinute,
            reminderRepeat: reminderRepeat,
            reminderSound: reminderSound,
          );
      await ReminderNotificationService.instance.sync(
        ref.read(appSettingsProvider),
      );
    } catch (error) {
      _showMessage('Could not update reminders: $error');
    }
  }

  Future<void> _pickTime(AppSettings settings) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: settings.reminderHour,
        minute: settings.reminderMinute,
      ),
    );
    if (time == null) return;
    await _saveReminders(
      reminderHour: time.hour,
      reminderMinute: time.minute,
    );
  }

  Future<void> _pickRepeat(AppSettings settings) async {
    final repeat = await _pickOption(
      title: 'Repeat',
      selected: settings.reminderRepeat,
      options: const ['Everyday', 'Weekdays', 'Weekends'],
    );
    if (repeat == null) return;
    await _saveReminders(reminderRepeat: repeat);
  }

  Future<void> _pickSound(AppSettings settings) async {
    final sound = await _pickOption(
      title: 'Reminder Sound',
      selected: settings.reminderSound,
      options: const ['Default', 'Silent'],
    );
    if (sound == null) return;
    await _saveReminders(reminderSound: sound);
  }

  Future<String?> _pickOption({
    required String title,
    required String selected,
    required List<String> options,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Text(title, style: context.textTheme.s18w600),
            ),
            for (final option in options)
              ListTile(
                title: Text(option),
                trailing: option == selected
                    ? const Icon(Icons.check, color: AppColors.primary)
                    : null,
                onTap: () => Navigator.pop(context, option),
              ),
          ],
        ),
      ),
    );
  }

  String _formatTime(AppSettings settings) => TimeOfDay(
        hour: settings.reminderHour,
        minute: settings.reminderMinute,
      ).format(context);

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(appSettingsProvider);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            const SectionTitle(title: 'Reminders'),
            Text(
              'Stay on track by setting reminders for your study sessions.',
              style: context.textTheme.s14w400.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
            24.verticalSpace,
            SettingsCard(
              children: [
                SettingsSwitchTile(
                  title: 'Daily Study Reminder',
                  subtitle: 'Receive a daily reminder to study.',
                  icon: Icons.notifications_outlined,
                  value: settings.dailyReminder,
                  onChanged: (value) =>
                      _saveReminders(dailyReminder: value),
                ),
                _ReminderTile(
                  title: 'Reminder Time',
                  subtitle: "Choose when you'd like to be reminded.",
                  value: _formatTime(settings),
                  onTap: () => _pickTime(settings),
                ),
                _ReminderTile(
                  title: 'Repeat',
                  subtitle: 'Select how often reminders are sent.',
                  value: settings.reminderRepeat,
                  onTap: () => _pickRepeat(settings),
                ),
                SettingsSwitchTile(
                  title: 'Quiz Reminder',
                  subtitle: 'Get reminded to complete your quizzes.',
                  icon: Icons.quiz_outlined,
                  value: settings.quizReminder,
                  onChanged: (value) => _saveReminders(quizReminder: value),
                ),
                SettingsSwitchTile(
                  title: 'Weekly Progress',
                  subtitle: 'Receive a summary of your study activity.',
                  icon: Icons.bar_chart_outlined,
                  value: settings.weeklyProgress,
                  onChanged: (value) => _saveReminders(weeklyProgress: value),
                ),
                _ReminderTile(
                  title: 'Reminder Sound',
                  subtitle: 'Choose the sound for reminder notifications.',
                  value: settings.reminderSound,
                  onTap: () => _pickSound(settings),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ReminderTile extends StatelessWidget {
  const _ReminderTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.textTheme.s15w500),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: context.textTheme.s13w400.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              value,
              style: context.textTheme.s14w400.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(width: 6.w),
            Icon(
              Icons.chevron_right_rounded,
              size: 20.sp,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
