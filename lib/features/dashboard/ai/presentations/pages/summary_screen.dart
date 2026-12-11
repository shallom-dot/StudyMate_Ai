import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/chat_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/quiz_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/note_analysis_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/sumarry_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/providers/quiz_providers.dart';
import 'package:studymate_ai/features/general_widgets/app_bar.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';
import 'package:studymate_ai/features/general_widgets/markdown_text.dart';
import 'package:studymate_ai/features/services/ai_service/gemini_service.dart';

class SummaryScreen extends ConsumerWidget {
  const SummaryScreen({super.key, required this.file, required this.summary});

  final PlatformFile file;
  final SummaryModel summary;

  void _goHome(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRouter.home,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materialsLoading = ref.watch(studyMaterialsLoadingProvider);
    final materialsError = ref.watch(studyMaterialsErrorProvider);
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goHome(context);
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppCustomAppBar(
          title: file.name.split('.').first,
          onBackPressed: () => _goHome(context),
        ),
        body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("AI Sumarry", style: context.textTheme.s22w600),
              12.verticalSpace,
              MarkdownText(
                data: summary.summary,
                style: context.textTheme.s15w400.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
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
              // AppButton(
              //   text: "Generate Quiz",
              //   onPressed: () {
              //     context.pushNamed(
              //       AppRouter.quizScreen,
              //       arguments: QuizScreenArgs(
              //         file: file,
              //         quiz: NoteAnalysisModel.dummy.quiz,
              //       ),
              //     );
              //   },
              //   backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              //   foregroundColor: AppColors.primary,
              //   borderColor: AppColors.primary,
              // ),

AppButton(
  text: materialsLoading
      ? "Preparing quiz..."
      : materialsError != null
          ? "Retry quiz generation"
          : "Generate Quiz",
  onPressed: materialsLoading
      ? null
      : () async {
          final analysis = ref.read(noteAnalysisProvider);

          if (analysis == null || analysis.quiz.questions.isEmpty) {
            await _retryStudyMaterials(context, ref);
            return;
          }

          context.pushNamed(
            AppRouter.quizScreen,
            arguments: QuizScreenArgs(file: file, quiz: analysis.quiz),
          );
        },
  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
  foregroundColor: AppColors.primary,
  borderColor: AppColors.primary,
),
              if (materialsError != null) ...[
                8.verticalSpace,
                Text(
                  _friendlyQuizError(materialsError),
                  style: context.textTheme.s12w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              16.verticalSpace,

              AppButton(
                text: "Ask AI About This Note",
                onPressed: () {
               context.pushNamed(
  AppRouter.aiScreen,
  arguments: ChatScreenArgs(
    file: file,
    summary: summary,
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
      ),
    );
  }

  Future<void> _retryStudyMaterials(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final loadingNotifier = ref.read(studyMaterialsLoadingProvider.notifier);
    final errorNotifier = ref.read(studyMaterialsErrorProvider.notifier);
    loadingNotifier.state = true;
    errorNotifier.state = null;

    try {
      final materials =
          await GeminiService().generateStudyMaterials(file);
      ref.read(noteAnalysisProvider.notifier).state = NoteAnalysisModel(
        summary: summary,
        quiz: materials.quiz,
        flashcards: materials.flashcards,
      );
    } catch (error) {
      errorNotifier.state = error.toString();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_friendlyQuizError(error.toString())),
          ),
        );
      }
    } finally {
      loadingNotifier.state = false;
    }
  }

  String _friendlyQuizError(String? error) {
    final message = (error ?? '').toLowerCase();
    if (message.contains('wi-fi-only')) {
      return 'Wi-Fi-only is enabled. Connect to Wi-Fi or turn off Download on Wi-Fi, then retry.';
    }
    if (message.contains('free_tier') ||
        message.contains('429') ||
        message.contains('resource_exhausted') ||
        message.contains('quota exceeded') ||
        message.contains('rate limit')) {
      return 'Gemini reached its free request limit. Wait about 20 seconds, then tap retry.';
    }
    if (message.contains('overloaded') ||
        message.contains('503') ||
        message.contains('unavailable')) {
      return 'Gemini is busy right now. Wait a moment, then tap retry.';
    }
    if (message.contains('timeout')) {
      return 'Gemini did not respond in time. Try again shortly.';
    }
    if (message.contains('socketexception') ||
        message.contains('failed host lookup') ||
        message.contains('connection')) {
      return 'Could not reach Gemini. Check your internet connection and retry.';
    }
    return 'Quiz generation failed. Tap retry. See the [materials] log for details.';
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
              decoration:  BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface,
                shape: BoxShape.circle,
              ),
            ),
          ),

          12.horizontalSpace,

          Expanded(
            child: MarkdownText(
              data: text,
              style: context.textTheme.s15w400.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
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
          MarkdownText(data: title, style: context.textTheme.s16w600),

          8.verticalSpace,

          MarkdownText(
            data: description,
            style: context.textTheme.s14w400.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
