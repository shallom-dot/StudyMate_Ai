import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';

class StatisticCard extends StatelessWidget {
  const StatisticCard({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 18.h),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: context.textTheme.s20w700.copyWith(color: AppColors.primary),
          ),

          6.verticalSpace,

          Text(
            label,
            style: context.textTheme.s14w500,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
