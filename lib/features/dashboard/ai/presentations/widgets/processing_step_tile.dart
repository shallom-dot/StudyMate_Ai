import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/processing_step_model.dart';

class ProcessingStepTile extends StatelessWidget {
  const ProcessingStepTile({
    super.key,
    required this.step,
  });

  final ProcessingStepModel step;

  @override
  Widget build(BuildContext context) {
    Widget leading;

    if (step.completed) {
      leading = CircleAvatar(
        radius: 12.r,
        backgroundColor: Colors.green,
        child: Icon(
          Icons.check,
          color: Colors.white,
          size: 14.sp,
        ),
      );
    } else if (step.active) {
      leading = SizedBox(
        width: 22.w,
        height: 22.w,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppColors.primary,
        ),
      );
    } else {
      leading = CircleAvatar(
        radius: 12.r,
        backgroundColor: AppColors.grey.withValues(alpha: .3),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          leading,

          SizedBox(width: 14.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: context.textTheme.s15w600,
                ),

                SizedBox(height: 2.h),

                Text(
                  step.description,
                  style: context.textTheme.s13w400.copyWith(
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}