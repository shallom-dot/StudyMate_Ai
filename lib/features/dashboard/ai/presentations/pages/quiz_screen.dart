import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/data/quiz_audio_service.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/quiz_result_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/quiz_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/quiz_option_tile.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/quiz_progress_bar.dart';
import 'package:studymate_ai/features/dashboard/profile/providers/study_statistics_provider.dart';
import 'package:studymate_ai/features/general_widgets/app_bar.dart';
import 'package:studymate_ai/features/general_widgets/markdown_text.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key, required this.file, required this.quiz});

  final PlatformFile file;
  final QuizModel quiz;

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int currentQuestion = 0;

  int score = 0;

  bool answered = false;

  int? selectedAnswer;

  late List<int?> userAnswers;

  @override
  void initState() {
    super.initState();

    userAnswers = List.filled(widget.quiz.questions.length, null);
  }

  QuizQuestionModel get question => widget.quiz.questions[currentQuestion];

  Future<void> _selectAnswer(int index) async {
    if (answered) return;

    answered = true;

    selectedAnswer = index;

    userAnswers[currentQuestion] = index;

    final isCorrect = index == question.answerIndex;

    if (isCorrect) {
      score++;
await QuizAudioService.correct();
    } else {
   await QuizAudioService.wrong();
    }

    setState(() {});

    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    if (currentQuestion == widget.quiz.questions.length - 1) {
      await QuizAudioService.complete();
      await _finishQuiz();
    } else {
      setState(() {
        currentQuestion++;

        answered = false;

        selectedAnswer = null;
      });
    }
  }

  Future<void> _finishQuiz() async {
    await ref.read(studyStatisticsProvider.notifier).recordQuiz(
          score: score,
          questionCount: widget.quiz.questions.length,
        );
    if (!mounted) return;
    context.pushReplacementNamed(
      AppRouter.quizResult,
      arguments: QuizResultScreenArgs(
        file: widget.file,
        quiz: widget.quiz,
        userAnswers: userAnswers,
        score: score,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppCustomAppBar(title: widget.file.name.split('.').first),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                "Question ${currentQuestion + 1} of ${widget.quiz.questions.length}",
                style: context.textTheme.s16w500,
              ),

              16.verticalSpace,

              QuizProgressBar(
                current: currentQuestion,
                total: widget.quiz.questions.length,
              ),

              32.verticalSpace,

              MarkdownText(
                data: question.question,
                style: context.textTheme.s22w600,
              ),

              28.verticalSpace,
              Expanded(
  child: AnimatedSwitcher(
    duration: const Duration(
      milliseconds: 350,
    ),

    transitionBuilder:
        (child, animation) {
      return SlideTransition(
        position: Tween(
          begin: const Offset(
            1,
            0,
          ),
          end: Offset.zero,
        ).animate(animation),

        child: FadeTransition(
          opacity: animation,
          child: child,
        ),
      );
    },

    child: ListView.builder(
      key: ValueKey(currentQuestion),

      itemCount: question.options.length,

      itemBuilder: (_, index) {
        final option =
            question.options[index];

        return QuizOptionTile(
          text: option,

          selected:
              selectedAnswer == index,

          correct:
              answered &&
              index ==
                  question.answerIndex,

          wrong:
              answered &&
              selectedAnswer == index &&
              index !=
                  question.answerIndex,

          onTap: () =>
              _selectAnswer(index),
        );
      },
    ),
  ),
),
Center(
  child: Text(
    answered
        ? "Preparing next question..."
        : "Select the correct answer",

    style:
        context.textTheme.s14w400.copyWith(
      color:
          Theme.of(context).colorScheme.onSurfaceVariant,
    ),
  ),
),
            ],
          ),
        ),
      ),
    );
  }
}
