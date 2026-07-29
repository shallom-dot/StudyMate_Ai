import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/quiz_review_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/quiz_model.dart';

import 'package:studymate_ai/features/general_widgets/app_bar.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';

class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({
    super.key,
    required this.file,
    required this.quiz,
    required this.userAnswers,
    required this.score,
  });

  final PlatformFile file;
  final QuizModel quiz;
  final List<int?> userAnswers;
  final int score;

  @override
  Widget build(BuildContext context) {
    final percent =
        ((score / quiz.questions.length) * 100).round();

    String message;

    if (percent >= 90) {
      message = "Outstanding!";
    } else if (percent >= 75) {
      message = "Excellent!";
    } else if (percent >= 60) {
      message = "Good Job!";
    } else {
      message = "Keep Practicing!";
    }

    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: const AppCustomAppBar(
        title: "Quiz Result",
      ),

      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [

            const Spacer(),

            Text(
              "🎉",
              style: TextStyle(fontSize: 70.sp),
            ),

            20.verticalSpace,

            Text(
              "Quiz Complete",
              style: context.textTheme.s24w700,
            ),

            16.verticalSpace,

            Text(
              "$score / ${quiz.questions.length}",
              style: context.textTheme.s40w700.copyWith(
                color: AppColors.primary,
              ),
            ),

            8.verticalSpace,

            Text(
              "$percent%",
              style: context.textTheme.s18w600,
            ),

            12.verticalSpace,

            Text(
              message,
              style: context.textTheme.s16w500,
            ),

            const Spacer(),

            AppButton(
              text: "Review Answers",
              onPressed: () {
                context.pushNamed(
                  AppRouter.reviewAnswers,
                  arguments: ReviewAnswersArgs(
                    file: file,
                    quiz: quiz,
                    userAnswers: userAnswers,
                  ),
                );
              },
            ),

            16.verticalSpace,

            AppButton(
              text: "Generate Flashcards",
              onPressed: () {},
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.primary,
              borderColor: AppColors.primary,
            ),

            16.verticalSpace,

            AppButton(
              text: "Ask AI",
              onPressed: () {},
              backgroundColor: AppColors.primaryDark1,
            ),

            16.verticalSpace,

            TextButton(
              onPressed: () {
                context.pop();
              },
              child: const Text("Back to Summary"),
            ),
          ],
        ),
      ),
    );
  }
}