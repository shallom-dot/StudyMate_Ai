import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'upload_file_icon.dart';

class UploadFileCard extends StatelessWidget {
  const UploadFileCard({
    super.key,
    required this.file,
    this.progress,
    this.showProgress = false,
    this.showRemove = false,
    this.onRemove,
  });

  final PlatformFile file;
  final double? progress;

  final bool showProgress;
  final bool showRemove;

  final VoidCallback? onRemove;

  String get fileSize {
    final kb = file.size / 1024;

    if (kb < 1024) {
      return "${kb.toStringAsFixed(1)} KB";
    }

    return "${(kb / 1024).toStringAsFixed(2)} MB";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              UploadFileIcon(
                extension: file.extension ?? '',
              ),

              SizedBox(width: 14.w),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      file.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.s16w600,
                    ),

                    SizedBox(height: 4.h),

                    Text(
                      fileSize,
                      style: context.textTheme.s13w400.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          if (showProgress) ...[
            SizedBox(height: 18.h),

            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6.h,
              ),
            ),

            SizedBox(height: 8.h),

            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "${((progress ?? 0) * 100).toInt()}%",
                style: context.textTheme.s12w500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}