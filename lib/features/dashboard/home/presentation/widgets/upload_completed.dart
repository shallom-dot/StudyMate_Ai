import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/widgets/upload_file_card.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';

class UploadCompletedCard extends StatelessWidget {
  const UploadCompletedCard({
    super.key,
    required this.file,
    required this.onGenerateSummary,
    required this.onUploadAnother,
  });

  final PlatformFile file;
  final VoidCallback onGenerateSummary;
  final VoidCallback onUploadAnother;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 24.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28.r,
            backgroundColor: Colors.green.withValues(alpha: .12),
            child: Icon(Icons.check_circle, color: Colors.green, size: 30.sp),
          ),

          SizedBox(height: 16.h),

          Text("Upload Successful", style: context.textTheme.s18w600),

          SizedBox(height: 8.h),

          Text(
            "Your lecture note is ready for summarization.",
            textAlign: TextAlign.center,
            style: context.textTheme.s14w400.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),

          SizedBox(height: 20.h),

          UploadFileCard(file: file),

          SizedBox(height: 24.h),

          AppButton(
  text: "Generate Summary",
  onPressed: () {
    context.pushNamed(
      AppRouter.processingScreen,
      arguments: file,
    );
  },   
    ),
            
          
        

          SizedBox(height: 12.h),

          AppButton(
            text: "Upload Another",
            onPressed: onUploadAnother,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            foregroundColor: AppColors.primary,
            borderColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
