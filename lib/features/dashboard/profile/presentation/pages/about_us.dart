import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/settings_card.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/settings_section_tile.dart';

class AboutStudyMateScreen extends StatelessWidget {
  const AboutStudyMateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            const SectionTitle(title: "About StudyMate AI"),

            Text(
              "StudyMate AI is your intelligent study companion, designed to help you understand, organize, and learn from your study materials more effectively. From AI-powered summaries to quizzes and flashcards, everything is built to make learning easier and more productive.",
              style: context.textTheme.s14w400.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.6,
              ),
            ),

            24.verticalSpace,

            SettingsCard(
              children: [
                _AboutTile(
                  title: "Our Mission",
                  content:
                      "To empower students with AI-powered tools that simplify learning, improve understanding, and boost academic success.",
                ),
                24.verticalSpace,
                _AboutTile(
                  title: "What You Can Do",
                  content:
                      "• Upload lecture notes\n"
                      "• Generate AI summaries\n"
                      "• Create quizzes instantly\n"
                      "• Ask questions about your notes\n"
                      "• Review with flashcards\n"
                      "• Track your study progress",
                ),
                20.verticalSpace,
                _AboutTile(
                  title: "Version",
                  content:
                      "Version 1.0.0\n"
                      "Build 100",
                ),
                20.verticalSpace,
                _AboutTile(
                  title: "Acknowledgements",
                  content:
                      "Thank you for choosing StudyMate AI. Your feedback helps us continue building a better learning experience for students everywhere.",
                ),
              ],
            ),

            40.verticalSpace,

            Center(
              child: Column(
                children: [
                  Text(
                    "StudyMate AI",
                    style: context.textTheme.s15w600.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    "Made to make learning smarter.",
                    style: context.textTheme.s13w400.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    "© 2026 StudyMate AI",
                    style: context.textTheme.s12w400.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutTile extends StatelessWidget {
  const _AboutTile({required this.title, required this.content});

  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.textTheme.s15w600),

        SizedBox(height: 6.h),

        Text(
          content,
          style: context.textTheme.s14w400.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}
