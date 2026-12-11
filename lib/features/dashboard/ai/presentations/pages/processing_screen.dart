import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/summary_screen_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/note_analysis_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/processing_step_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/quiz_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/providers/quiz_providers.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/processing_step_tile.dart';
import 'package:studymate_ai/features/services/ai_service/gemini_service.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/sumarry_model.dart';

class ProcessingScreen extends ConsumerStatefulWidget {
 const ProcessingScreen({
    super.key,
    required this.file,
  });

  final PlatformFile file;


  @override
  ConsumerState<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends ConsumerState<ProcessingScreen> {
  late List<ProcessingStepModel> _steps;

  @override
  void initState() {
    super.initState();

    _steps = [
      const ProcessingStepModel(
        title: "Reading Document",
        description: "Extracting text from your lecture note.",
        active: true,
      ),

      const ProcessingStepModel(
        title: "Understanding Concepts",
        description: "Finding important topics and keywords.",
      ),

      const ProcessingStepModel(
        title: "Generating Summary",
        description: "Writing concise study notes.",
      ),

      const ProcessingStepModel(
        title: "Preparing Study Materials",
        description: "Creating flashcards and quizzes.",
      ),
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(_startProcessing());
      }
    });
  }



Future<void> _generateStudyMaterialsInBackground({
  required GeminiService service,
  required SummaryModel summary,
  required StateController<NoteAnalysisModel?> analysisNotifier,
  required StateController<bool> loadingNotifier,
  required StateController<String?> errorNotifier,
}) async {
  try {
    final materials = await service.generateStudyMaterials(widget.file);
    analysisNotifier.state = NoteAnalysisModel(
      summary: summary,
      quiz: materials.quiz,
      flashcards: materials.flashcards,
    );
  } catch (error) {
    debugPrint('Study materials failed: $error');
    errorNotifier.state = error.toString();
  } finally {
    loadingNotifier.state = false;
  }
}

Future<void> _startProcessing() async {
  final service = GeminiService();
  final analysisNotifier = ref.read(noteAnalysisProvider.notifier);
  final loadingNotifier = ref.read(studyMaterialsLoadingProvider.notifier);
  final errorNotifier = ref.read(studyMaterialsErrorProvider.notifier);

  analysisNotifier.state = null;
  loadingNotifier.state = true;
  errorNotifier.state = null;

  final summaryFuture = service.summarize(widget.file);
  summaryFuture.ignore();

  try {
    for (int i = 0; i < _steps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;

      // Hold the "Generating Summary" step until the summary is ready.
      if (i == _steps.length - 2) {
        await summaryFuture;
        if (!mounted) return;
      }

      setState(() {
        _steps[i] = _steps[i].copyWith(completed: true, active: false);
        if (i + 1 < _steps.length) {
          _steps[i + 1] = _steps[i + 1].copyWith(active: true);
        }
      });
    }

    final summary = await summaryFuture;

    // Only set a placeholder if the full result hasn't landed already.
    analysisNotifier.state ??= NoteAnalysisModel(
      summary: summary,
      quiz: const QuizModel(questions: []),
      flashcards: const [],
    );

    unawaited(_generateStudyMaterialsInBackground(
      service: service,
      summary: summary,
      analysisNotifier: analysisNotifier,
      loadingNotifier: loadingNotifier,
      errorNotifier: errorNotifier,
    ));

    if (!mounted) return;

    context.pushReplacementNamed(
      AppRouter.summaryScreen,
      arguments: SummaryScreenArgs(file: widget.file, summary: summary),
    );
  } catch (error) {
    loadingNotifier.state = false;
    if (!mounted) return;

    final errorMessage = error.toString().toLowerCase();
    final message = errorMessage.contains('wi-fi-only')
        ? 'Wi-Fi-only is enabled. Connect to Wi-Fi or turn off Download on Wi-Fi, then retry.'
        : errorMessage.contains('free_tier') ||
            errorMessage.contains('429') ||
            errorMessage.contains('resource_exhausted') ||
            errorMessage.contains('quota exceeded') ||
            errorMessage.contains('rate limit')
        ? 'Gemini reached its free request limit. Wait about 20 seconds and try again.'
        : errorMessage.contains('503') ||
            errorMessage.contains('overloaded') ||
            errorMessage.contains('unavailable')
        ? 'The AI service is busy right now. Please try again in a moment.'
        : errorMessage.contains('timeoutexception')
            ? 'This is taking too long. Please try again.'
            : 'Could not analyze note: $error';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    context.pop();
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 84.w,
                height: 84.w,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: .08),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: AppColors.primary,
                  size: 60.sp,
                ),
              ),

              28.verticalSpace,

              Text(
                "Generating Summary",
                style: context.textTheme.s22w600,
              ),

            10.verticalSpace,

              Text(
                "StudyMate AI is analyzing your lecture note.",
                textAlign: TextAlign.center,
                style: context.textTheme.s14w400.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),

              48.verticalSpace,

              Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: .03),
                  borderRadius: BorderRadius.circular(18.r),
                ),
                child: Column(
                  children: _steps
                      .map(
                        (step) => ProcessingStepTile(
                          step: step,
                        ),
                      )
                      .toList(),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
