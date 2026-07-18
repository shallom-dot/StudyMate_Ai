import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/Library/models/recent_notes_model.dart';
import 'package:studymate_ai/features/widgets/app_svg_icon.dart';

class RecentNoteCard extends StatelessWidget {
  const RecentNoteCard({super.key, required this.note});

  final RecentNoteModel note;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: note.onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),

          border: Border.all(color: AppColors.borderLine, width: .8),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.02),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              width: 42.w,
              height: 42.w,
              decoration: BoxDecoration(
                color: const Color(0xffF7F8FC),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(child: note.icon),
            ),

            14.horizontalSpace,

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.s14w600.copyWith(
                      color: AppColors.lightBlack,
                    ),
                  ),

                  4.verticalSpace,

                  Text(
                    note.date,
                    style: context.textTheme.s12w400.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),

            InkWell(
              borderRadius: BorderRadius.circular(50),
              onTap: note.onMore,
              child: Padding(
                padding: EdgeInsets.all(6.r),
                child: Icon(
                  Icons.more_vert,
                  size: 18.sp,
                  color: AppColors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
