import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/Library/providers/recent_notes_provider.dart';
import 'package:studymate_ai/features/dashboard/profile/providers/study_statistics_provider.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/profile_header.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/profile_menu_section.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/profile_menu_tile.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/settings_section_tile.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/statistics_section.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/features/services/providers/auth_providers.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(recentNotesProvider.notifier).load();
      ref.read(studyStatisticsProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              const ProfileHeader(),

              24.verticalSpace,

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(
                      title: "Study Statistics",
                    ),

                    16.verticalSpace,

                    const StatisticsSection(),

                    28.verticalSpace,

                    ProfileMenuSection(
                      children: [
                        ProfileMenuTile(
                          title: "Settings",
                          icon: AppSvgIcon(
                            path: Assets.svgs.setting.path,
                          ),
                          onTap: () {
                            context.pushNamed(AppRouter.setting);
                          },
                        ),

                        ProfileMenuTile(
                          title: "Study Reminders",
                          icon: AppSvgIcon(
                            path: Assets.svgs.notification.path,
                          ),
                          onTap: () {
                            context.pushNamed(AppRouter.reminders);
                          },
                        ),

                        ProfileMenuTile(
                          title: "Help & Support",
                          icon: AppSvgIcon(
                            path: Assets.svgs.help.path,
                          ),
                          onTap: () {
                              context.pushNamed(AppRouter.help);
                          },
                        ),

                        ProfileMenuTile(
                          title: "About StudyMate AI",
                          icon: AppSvgIcon(
                            path: Assets.svgs.statement.path,
                          ),
                          onTap: () {
                            context.pushNamed(AppRouter.aboutUs);
                          },
                        ),

                        ProfileMenuTile(
                          title: "Logout",
                          icon: AppSvgIcon(
                            path: Assets.svgs.logout.path,
                            color: AppColors.error,
                          ),
                          isDestructive: true,
                          showArrow: false,
                       onTap: () async {
  await ref.read(authProvider.notifier).signOut();
  if (!context.mounted) return;
  Navigator.of(
    context,
  ).pushNamedAndRemoveUntil(AppRouter.login, (route) => false);
},
                        ),
                      ],
                    ),

                    24.verticalSpace,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
