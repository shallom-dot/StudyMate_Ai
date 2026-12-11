import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/chat_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/quiz_review_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/quiz_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/flashcard_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/note_analysis_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/providers/quiz_providers.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/pages/flashcards_screen.dart';
import 'package:studymate_ai/features/services/ai_service/gemini_service.dart';

import 'package:studymate_ai/features/general_widgets/app_bar.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';

class QuizResultScreen extends ConsumerStatefulWidget {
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
  ConsumerState<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends ConsumerState<QuizResultScreen> {
  Future<void> _openFlashcards() async {
    final savedFlashcards =
        ref.read(noteAnalysisProvider)?.flashcards ?? const [];

    if (savedFlashcards.isNotEmpty) {
      await _showFlashcards(savedFlashcards);
      return;
    }

    final loadingNotifier = ref.read(studyMaterialsLoadingProvider.notifier);
    final errorNotifier = ref.read(studyMaterialsErrorProvider.notifier);
    loadingNotifier.state = true;
    errorNotifier.state = null;

    try {
      final flashcards =
          await GeminiService().generateFlashcards(widget.file);

      final existingAnalysis = ref.read(noteAnalysisProvider);
      if (existingAnalysis != null) {
        ref.read(noteAnalysisProvider.notifier).state = NoteAnalysisModel(
          summary: existingAnalysis.summary,
          quiz: existingAnalysis.quiz,
          flashcards: flashcards,
        );
      }

      if (mounted) {
        await _showFlashcards(flashcards);
      }
    } catch (error) {
      errorNotifier.state = error.toString();
      debugPrint('Flashcard generation failed: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              error.toString().toLowerCase().contains('wi-fi-only')
                  ? 'Download on Wi-Fi is enabled. Connect to Wi-Fi or turn off that setting to generate flashcards.'
                  : 'Flashcards could not be generated. Try again shortly.',
            ),
          ),
        );
      }
    } finally {
      loadingNotifier.state = false;
    }
  }

  Future<void> _showFlashcards(List<FlashcardModel> flashcards) async {
    await context.push<void>(
      MaterialPageRoute<void>(
        builder: (_) => FlashcardsScreen(
          title: widget.file.name.split('.').first,
          flashcards: flashcards,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final flashcards = ref.watch(noteAnalysisProvider)?.flashcards ?? const [];
    final materialsLoading = ref.watch(studyMaterialsLoadingProvider);
    final percent =
        widget.quiz.questions.isEmpty
            ? 0
            : ((widget.score / widget.quiz.questions.length) * 100).round();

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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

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
              "${widget.score} / ${widget.quiz.questions.length}",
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
                    file: widget.file,
                    quiz: widget.quiz,
                    userAnswers: widget.userAnswers,
                  ),
                );
              },
            ),

            16.verticalSpace,

            AppButton(
              text: materialsLoading
                  ? "Preparing Flashcards..."
                  : flashcards.isEmpty
                      ? "Generate Flashcards"
                      : "Study Flashcards",
              onPressed: materialsLoading ? null : _openFlashcards,
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              foregroundColor: AppColors.primary,
              borderColor: AppColors.primary,
            ),

            16.verticalSpace,

            AppButton(
              text: "Ask AI",
              onPressed: () {
                context.pushNamed(
                  AppRouter.aiScreen,
                  arguments: ChatScreenArgs(
                    file: widget.file,
                    summary: ref.read(noteAnalysisProvider)?.summary,
                  ),
                );
              },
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
