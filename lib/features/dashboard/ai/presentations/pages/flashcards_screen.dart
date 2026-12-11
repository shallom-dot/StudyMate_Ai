import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/flashcard_model.dart';
import 'package:studymate_ai/features/general_widgets/app_bar.dart';
import 'package:studymate_ai/features/general_widgets/markdown_text.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({
    super.key,
    required this.title,
    required this.flashcards,
  });

  final String title;
  final List<FlashcardModel> flashcards;

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  int _index = 0;
  bool _showAnswer = false;

  void _move(int direction) {
    setState(() {
      _index =
          (_index + direction).clamp(0, widget.flashcards.length - 1).toInt();
      _showAnswer = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = widget.flashcards[_index];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppCustomAppBar(title: widget.title),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              Text(
                'Card ${_index + 1} of ${widget.flashcards.length}',
                style: context.textTheme.s16w500,
              ),
              12.verticalSpace,
              LinearProgressIndicator(
                value: (_index + 1) / widget.flashcards.length,
                color: AppColors.primary,
                backgroundColor: AppColors.primary.withValues(alpha: .12),
              ),
              24.verticalSpace,
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _showAnswer = !_showAnswer),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: Container(
                      key: ValueKey('$_index-$_showAnswer'),
                      width: double.infinity,
                      padding: EdgeInsets.all(24.w),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: .05),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: .2),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _showAnswer ? 'Answer' : 'Question',
                            style: context.textTheme.s14w500.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                          20.verticalSpace,
                          MarkdownText(
                            data: _showAnswer ? card.back : card.front,
                            textAlign: TextAlign.center,
                            style: context.textTheme.s22w600.copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          24.verticalSpace,
                          Text(
                            'Tap card to flip',
                            style: context.textTheme.s12w400.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              20.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _index == 0 ? null : () => _move(-1),
                      child: const Text('Previous'),
                    ),
                  ),
                  12.horizontalSpace,
                  Expanded(
                    child: FilledButton(
                      onPressed: _index == widget.flashcards.length - 1
                          ? null
                          : () => _move(1),
                      child: const Text('Next'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
