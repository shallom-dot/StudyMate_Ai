import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';

class SuggestionChip extends StatelessWidget {
  const SuggestionChip({
    super.key,
    required this.text,
    required this.onTap,
  });

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(30.r),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 10.w,
          vertical: 6.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: .03),
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: .15),
          ),
        ),
        child: Text(
          text,
          style: context.textTheme.s12w400.copyWith(
            color: AppColors.primaryDark,
          ),
        ),
      ),
    );
  }
}