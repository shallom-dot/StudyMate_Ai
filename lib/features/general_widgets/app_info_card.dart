import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.svg,
    required this.title,
    required this.description,
    this.backgroundColor,
    this.iconBackgroundColor,
    this.titleColor,
    this.descriptionColor,
    this.padding,
  });

  final String svg;
  final String title;
  final String description;

  final Color? backgroundColor;
  final Color? iconBackgroundColor;
  final Color? titleColor;
  final Color? descriptionColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:
          padding ??
          EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
      decoration: BoxDecoration(
        border: Border.all(
          width: 0.65,
          color: AppColors.primary),
        color:
            backgroundColor ??
            AppColors.primary.withValues(alpha: .03),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: AppSvgIcon(
              path: svg,
              width: 16.w,
              height: 16.h,
              color: AppColors.primaryDark1,
            ),
          ),

          SizedBox(width: 8.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textTheme.s12w600.copyWith(
                    color:
                        titleColor ??
                        AppColors.primaryDark1,
                  ),
                ),

                SizedBox(height: 4.h),

                Text(
                  description,
                  style: context.textTheme.s10w400.copyWith(
                    color:
                        descriptionColor ??
                        AppColors.primaryDark1,
                    height: 1.5,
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