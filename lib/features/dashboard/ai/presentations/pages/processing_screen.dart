import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/summary_screen_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/note_analysis_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/processing_step_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/widgets/processing_step_tile.dart';

class ProcessingScreen extends StatefulWidget {
 const ProcessingScreen({
    super.key,
    required this.file,
  });

  final PlatformFile file;
//   final summary = SummaryModel(
//   summary:
//       "Data structures are specialized ways of organizing and storing data efficiently. They improve the performance of algorithms and make software easier to maintain.",

//   keyPoints: const [
//     "Data structures organize data efficiently.",
//     "Arrays store elements sequentially in memory.",
//     "Linked lists allow dynamic memory allocation.",
//     "Trees are useful for searching and sorting.",
//     "Graphs represent relationships between objects.",
//   ],

//   definitions: const [
//     DefinitionModel(
//       title: "Array",
//       description:
//           "A collection of elements stored in contiguous memory locations.",
//     ),
//     DefinitionModel(
//       title: "Stack",
//       description:
//           "A linear data structure that follows the Last-In First-Out (LIFO) principle.",
//     ),
//     DefinitionModel(
//       title: "Queue",
//       description:
//           "A linear data structure that follows the First-In First-Out (FIFO) principle.",
//     ),
//   ],
// );

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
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

    _startProcessing();
  }

  Future<void> _startProcessing() async {
    for (int i = 0; i < _steps.length; i++) {
      await Future.delayed(const Duration(seconds: 1));

      if (!mounted) return;

      setState(() {
        _steps[i] = _steps[i].copyWith(
          completed: true,
          active: false,
        );

        if (i + 1 < _steps.length) {
          _steps[i + 1] = _steps[i + 1].copyWith(
            active: true,
          );
        }
      });
    }

    await Future.delayed(const Duration(milliseconds: 700));

    if (!mounted) return;

 context.pushReplacementNamed(
  AppRouter.summaryScreen,
  arguments: SummaryScreenArgs(
    file: widget.file,
    summary: NoteAnalysisModel.dummy.summary,
  ),
);
    
  
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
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
                  color: AppColors.primaryText,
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