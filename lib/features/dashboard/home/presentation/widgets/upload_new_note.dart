import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class UploadNoteCard extends StatelessWidget {
  const UploadNoteCard({
    super.key,
    this.onTap,
    this.onAddPressed,
    this.title = 'Upload New Note',
    this.subtitle = 'Upload PDF or other document',
  });

  final VoidCallback? onTap;
  final VoidCallback? onAddPressed;

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18.r),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 14.w,
          vertical: 14.h,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
            width: .8,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42.w,
              height: 42.w,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: .08),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: AppSvgIcon(
                  path: Assets.svgs.send2.path,
                  width: 20.w,
                  height: 20.w,
                  color: AppColors.primaryDark1,
                ),
              ),
            ),

            14.horizontalSpace,

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textTheme.s15w700.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),

                  3.verticalSpace,

                  Text(
                    subtitle,
                    style: context.textTheme.s12w400.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            GestureDetector(
              onTap: onAddPressed,
              child: Container(
                width: 42.w,
                height: 42.w,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 22.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}