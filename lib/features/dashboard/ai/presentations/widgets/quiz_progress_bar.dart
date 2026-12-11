import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/utils/colors.dart';

class QuizProgressBar extends StatelessWidget {
  const QuizProgressBar({
    super.key,
    required this.current,
    required this.total,
  });

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final progress = (current + 1) / total;

    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: progress),
        duration: const Duration(milliseconds: 350),
        builder: (_, value, __) {
          return LinearProgressIndicator(
            value: value,
            minHeight: 8.h,
            backgroundColor: Theme.of(context).colorScheme.outlineVariant,
            valueColor: const AlwaysStoppedAnimation(
              AppColors.primary,
            ),
          );
        },
      ),
    );
  }
}
