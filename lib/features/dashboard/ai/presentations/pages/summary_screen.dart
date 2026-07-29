import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/chat_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/quiz_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/note_analysis_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/sumarry_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/pages/ai_screen.dart';
import 'package:studymate_ai/features/general_widgets/app_bar.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key, required this.file, required this.summary});

  final PlatformFile file;
  final SummaryModel summary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppCustomAppBar(title: file.name.split('.').first),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("AI Sumarry", style: context.textTheme.s22w600),
              12.verticalSpace,
              Text(
                summary.summary,
                // lorem1,
                style: context.textTheme.s15w400.copyWith(
                  color: AppColors.primaryText,
                  height: 1.7,
                ),
              ),

              28.verticalSpace,

              Text("Key Points", style: context.textTheme.s20w600),

              12.verticalSpace,
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: summary.keyPoints.length,
                separatorBuilder: (_, __) => 4.verticalSpace,
                itemBuilder: (_, index) {
                  return _bullet(context, summary.keyPoints[index]);
                },
              ),

              28.verticalSpace,

              Text("Important Definitions", style: context.textTheme.s20w600),

              12.verticalSpace,
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: summary.definitions.length,
                separatorBuilder: (_, __) => 12.verticalSpace,
                itemBuilder: (_, index) {
                  final definition = summary.definitions[index];

                  return _definition(
                    context,
                    definition.title,
                    definition.description,
                  );
                },
              ),

              36.verticalSpace,
              AppButton(
                text: "Generate Quiz",
                onPressed: () {
                  context.pushNamed(
                    AppRouter.quizScreen,
                    arguments: QuizScreenArgs(
                      file: file,
                      quiz: NoteAnalysisModel.dummy.quiz,
                    ),
                  );
                },
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.primary,
                borderColor: AppColors.primary,
              ),

              16.verticalSpace,

              AppButton(
                text: "Ask AI About This Note",
                onPressed: () {
               context.pushNamed(
  AppRouter.aiScreen,
  arguments: ChatScreenArgs(
    file: file,
  ),
);
                },
                backgroundColor: AppColors.primaryDark1,
              ),

              30.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }

  Widget _bullet(BuildContext context, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 7.h),
            child: Container(
              width: 6.w,
              height: 6.w,
              decoration: const BoxDecoration(
                color: AppColors.primaryText,
                shape: BoxShape.circle,
              ),
            ),
          ),

          12.horizontalSpace,

          Expanded(
            child: Text(
              text,
              style: context.textTheme.s15w400.copyWith(
                color: AppColors.primaryText,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _definition(BuildContext context, String title, String description) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: .04),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.textTheme.s16w600),

          8.verticalSpace,

          Text(
            description,
            style: context.textTheme.s14w400.copyWith(
              color: AppColors.primaryText,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
