import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/processing_step_model.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class ProcessingStepTile extends StatelessWidget {
  const ProcessingStepTile({super.key, required this.step});

  final ProcessingStepModel step;

  @override
  Widget build(BuildContext context) {
    Widget leading;

    if (step.completed) {
      leading = CircleAvatar(
        radius: 12.r,
        backgroundColor: AppColors.success,
        child: AppSvgIcon(path: Assets.svgs.whiteTick.path),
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
        backgroundColor: Theme.of(context)
            .colorScheme
            .onSurfaceVariant
            .withValues(alpha: .3),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          leading,

          14.horizontalSpace,

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(step.title, style: context.textTheme.s16w500),

                4.verticalSpace,

                Text(
                  step.description,
                  style: context.textTheme.s12w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    height: 1.5,
                    letterSpacing: 0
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
