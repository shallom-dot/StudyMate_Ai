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

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);
    final notifier = ref.read(appSettingsProvider.notifier);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    const SectionTitle(title: 'Preferences'),
                    SettingsCard(
                      children: [
                        SettingsSwitchTile(
                          title: 'Notifications',
                          subtitle: 'Receive app notifications',
                          icon: Icons.notifications_outlined,
                          value: settings.notifications,
                          onChanged: (enabled) async {
                            try {
                              if (enabled) {
                                final granted =
                                    await ReminderNotificationService.instance
                                        .requestPermission();
                                if (!granted) {
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Allow notifications and scheduled alarms in device settings to receive reminders.',
                                      ),
                                    ),
                                  );
                                  return;
                                }
                              }
                              await notifier.setNotifications(enabled);
                              await ReminderNotificationService.instance.sync(
                                ref.read(appSettingsProvider),
                              );
                            } catch (error) {
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Could not update notification settings: $error',
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                        SettingsSwitchTile(
                          title: 'Dark Mode',
                          subtitle: 'Switch between light and dark mode',
                          icon: Icons.dark_mode_outlined,
                          value: settings.darkMode,
                          onChanged: notifier.setDarkMode,
                        ),
                      ],
                    ),
                    24.verticalSpace,
                    const SectionTitle(title: 'Study'),
                    SettingsCard(
                      children: [
                        SettingsSwitchTile(
                          title: 'Auto-save Notes',
                          subtitle: 'Automatically save uploaded notes',
                          icon: Icons.save_outlined,
                          value: settings.autoSaveNotes,
                          onChanged: notifier.setAutoSaveNotes,
                        ),
                        SettingsSwitchTile(
                          title: 'Download on Wi-Fi',
                          subtitle: 'Only download files using Wi-Fi',
                          icon: Icons.wifi_outlined,
                          value: settings.wifiOnly,
                          onChanged: notifier.setWifiOnly,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              24.verticalSpace,
              Column(
                children: [
                  Text(
                    'Version 1.0.0',
                    style: context.textTheme.s14w600.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    'Built to make studying smarter.',
                    style: context.textTheme.s12w400.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: 12.h),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
