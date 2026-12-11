import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/markdown_text.dart';

class QuizOptionTile extends StatelessWidget {
  const QuizOptionTile({
    super.key,
    required this.text,
    required this.onTap,
    required this.selected,
    required this.correct,
    required this.wrong,
  });

  final String text;
  final VoidCallback onTap;

  final bool selected;
  final bool correct;
  final bool wrong;

  @override
  Widget build(BuildContext context) {
    Color border = Theme.of(context).colorScheme.outlineVariant;
    Color bg = Theme.of(context).colorScheme.surface;
    Color iconColor = Colors.transparent;
    IconData? icon;

    if (correct) {
      border = Colors.green;
      bg = Colors.green.withValues(alpha: .08);
      icon = Icons.check_circle;
      iconColor = Colors.green;
    }

    if (wrong) {
      border = Colors.red;
      bg = Colors.red.withValues(alpha: .08);
      icon = Icons.cancel;
      iconColor = Colors.red;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: border,
          width: 1.4,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(18.w),
          child: Row(
            children: [
              Expanded(
                child: MarkdownText(
                  data: text,
                  style: context.textTheme.s15w500,
                ),
              ),
              AnimatedOpacity(
                opacity: icon == null ? 0 : 1,
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  icon,
                  color: iconColor,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
