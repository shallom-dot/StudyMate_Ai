import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/Library/models/recent_notes_model.dart';

class RecentNoteCard extends StatelessWidget {
  const RecentNoteCard({
    super.key,
    required this.note,
    this.onTap,
  });

  final RecentNoteModel note;
  final VoidCallback? onTap;

  String get _dateLabel {
    final uploadedAt = note.uploadedAt.toLocal();
    final now = DateTime.now();
    final isToday = uploadedAt.year == now.year &&
        uploadedAt.month == now.month &&
        uploadedAt.day == now.day;
    if (isToday) return 'Today, ${DateFormat('h:mm a').format(uploadedAt)}';

    final yesterday = now.subtract(const Duration(days: 1));
    final isYesterday = uploadedAt.year == yesterday.year &&
        uploadedAt.month == yesterday.month &&
        uploadedAt.day == yesterday.day;
    if (isYesterday) return 'Yesterday';
    return DateFormat('MMM d, yyyy').format(uploadedAt);
  }

  IconData get _fileIcon => switch (note.extension) {
        'pdf' => Icons.picture_as_pdf_rounded,
        'doc' || 'docx' => Icons.description_rounded,
        'ppt' || 'pptx' => Icons.slideshow_rounded,
        'md' => Icons.notes_rounded,
        _ => Icons.article_rounded,
      };

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Theme.of(context).colorScheme.outlineVariant, width: .8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .02),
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
                color: AppColors.primary.withValues(alpha: .08),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(_fileIcon, color: AppColors.primary, size: 22.sp),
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
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  4.verticalSpace,
                  Text(
                    _dateLabel,
                    style: context.textTheme.s12w400.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
