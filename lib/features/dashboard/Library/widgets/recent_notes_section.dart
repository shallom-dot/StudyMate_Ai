import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/Library/models/recent_notes_model.dart';
import 'package:studymate_ai/features/dashboard/Library/widgets/recent_notes_card.dart';


class RecentNotesSection extends StatelessWidget {
  const RecentNotesSection({
    super.key,
    required this.notes,
    this.onSeeAll,
  });

  final List<RecentNoteModel> notes;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [

            Text(
              "Recent Notes",
              style: context.textTheme.s16w700.copyWith(
                color: AppColors.lightBlack,
              ),
            ),

            const Spacer(),

            GestureDetector(
              onTap: onSeeAll,
              child: Text(
                "See all",
                style: context.textTheme.s14w600.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),

        16.verticalSpace,

        ...notes.map(
          (note) => Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: RecentNoteCard(note: note),
          ),
        ),
      ],
    );
  }
}