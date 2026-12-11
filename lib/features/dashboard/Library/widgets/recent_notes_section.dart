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
    this.onNoteTap,
    this.title = 'Recent Notes',
    this.emptyMessage = 'Your uploaded notes will appear here.',
  });

  final List<RecentNoteModel> notes;
  final VoidCallback? onSeeAll;
  final ValueChanged<RecentNoteModel>? onNoteTap;
  final String title;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          children: [

            Text(
              title,
              style: context.textTheme.s16w700.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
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

        if (notes.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: Text(
              emptyMessage,
              style: context.textTheme.s14w400.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          ...notes.map(
            (note) => Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: RecentNoteCard(
                note: note,
                onTap: () => onNoteTap?.call(note),
              ),
            ),
          ),
      ],
    );
  }
}
