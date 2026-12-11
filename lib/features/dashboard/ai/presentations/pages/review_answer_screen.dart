import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';

import 'package:studymate_ai/features/dashboard/ai/presentations/models/quiz_model.dart';

import 'package:studymate_ai/features/general_widgets/app_bar.dart';
import 'package:studymate_ai/features/general_widgets/markdown_text.dart';

class ReviewAnswersScreen extends StatelessWidget {
  const ReviewAnswersScreen({
    super.key,
    required this.file,
    required this.quiz,
    required this.userAnswers,
  });

  final PlatformFile file;

  final QuizModel quiz;

  final List<int?> userAnswers;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppCustomAppBar(
        title: file.name.split('.').first,
      ),

      body: ListView.separated(
        padding: EdgeInsets.all(20.w),

        itemCount: quiz.questions.length,

        separatorBuilder: (_, __) =>
            SizedBox(height: 20.h),

        itemBuilder: (_, index) {
          final question =
              quiz.questions[index];

          final selected =
              userAnswers[index];

          final correct =
              question.answerIndex;

          final isCorrect =
              selected == correct;

          return Container(
            padding: EdgeInsets.all(18.w),

            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(16.r),

              color: AppColors.primary.withValues(
                alpha: .04,
              ),
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  "Question ${index + 1}",
                  style: context.textTheme.s14w600,
                ),

                12.verticalSpace,

                MarkdownText(
                  data: question.question,
                  style: context.textTheme.s18w600,
                ),

                20.verticalSpace,

                Text(
                  "Your Answer",
                  style: context.textTheme.s14w500,
                ),

                8.verticalSpace,

                MarkdownText(
                  data: selected == null
                      ? "Not answered"
                      : question.options[selected],

                  style: context.textTheme.s15w500.copyWith(
                    color: isCorrect
                        ? Colors.green
                        : Colors.red,
                  ),
                ),

                20.verticalSpace,

                Text(
                  "Correct Answer",
                  style: context.textTheme.s14w500,
                ),

                8.verticalSpace,

                MarkdownText(
                  data: question.options[correct],
                  style: context.textTheme.s15w600.copyWith(
                    color: Colors.green,
                  ),
                ),

                20.verticalSpace,

                Text(
                  "Explanation",
                  style: context.textTheme.s14w500,
                ),

                8.verticalSpace,

                MarkdownText(
  data: question.explanation ?? 'No explanation available.',
  style: context.textTheme.s15w400.copyWith(
    height: 1.6,
  ),
),
              ],
            ),
          );
        },
      ),
    );
  }
}
