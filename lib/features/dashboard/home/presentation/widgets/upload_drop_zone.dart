import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/config/utils/enums.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/models/upload_status_model.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/widgets/upload_file_card.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';

class UploadDropZone extends StatelessWidget {
  const UploadDropZone({
    super.key,
    required this.status,
    required this.onBrowse,
    required this.onRemove,
    required this.onContinue,
  });

  final UploadStatus status;
  final VoidCallback onBrowse;
  final VoidCallback onRemove;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(16.r),
        color: AppColors.primary,
        dashPattern: const [6, 4],
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: .03),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: switch (status.state) {
          UploadState.idle => _buildIdle(context),

          UploadState.selected => _buildSelected(context),

          UploadState.uploading => _buildUploading(context),

          UploadState.completed => _buildIdle(context),

          // UploadState.error => _buildIdle(context),
        },
      ),
    );
  }

  Widget _buildIdle(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.cloud_upload_outlined,
          size: 56.sp,
          color: AppColors.primary,
        ),

        SizedBox(height: 16.h),

        Text("Drag & Drop your file here", style: context.textTheme.s16w600),

        SizedBox(height: 8.h),

        Text("or", style: context.textTheme.s14w400.copyWith()),

        SizedBox(height: 16.h),

        AppButton(
          width: 200.w,
          onPressed: onBrowse,
          text: 'Browse Files',
          backgroundColor: AppColors.primaryDark1,
        ),
        16.verticalSpace,

        Text(
          "PDF • DOCX • PPTX • TXT • MD • Max 14 MB",
          textAlign: TextAlign.center,
          style: context.textTheme.s12w500.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildSelected(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        UploadFileCard(
          file: status.file!,
          showRemove: true,
          onRemove: onRemove,
        ),

        SizedBox(height: 24.h),

        Container(
          width: 64.w,
          height: 64.w,
          decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: .1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check_circle_rounded,
            color: Colors.green,
            size: 36.sp,
          ),
        ),

        SizedBox(height: 20.h),

        Text(
          "Ready for AI Processing",
          style: context.textTheme.s18w600,
          textAlign: TextAlign.center,
        ),

        SizedBox(height: 10.h),

        Text(
          "We'll securely upload your lecture note and prepare it for AI-powered summaries, flashcards, quizzes, and chat.",
          textAlign: TextAlign.center,
          style: context.textTheme.s14w400.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),

        SizedBox(height: 32.h),

        Row(
          children: [
            Expanded(
              child: AppButton(
                text: "Cancel",
                onPressed: onRemove,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                foregroundColor: AppColors.primary,
                borderColor: AppColors.primary,
              ),
            ),

            SizedBox(width: 12.w),

            Expanded(
              child: AppButton(text: "Upload",
               onPressed: onContinue),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUploading(BuildContext context) {
    return Column(
      children: [
        UploadFileCard(
          file: status.file!,
          progress: status.progress,
          showProgress: true,
        ),

        SizedBox(height: 24.h),

        const CircularProgressIndicator(),

        SizedBox(height: 16.h),

        Text("Uploading...", style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
      ],
    );
  }
}
