import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/file_extensions.dart';
import 'package:studymate_ai/features/general_widgets/app_image_icon.dart';

class UploadFileIcon extends StatelessWidget {
  const UploadFileIcon({
    super.key,
    required this.extension,
    this.size = 48,
  });

  final String extension;
  final double size;

  @override
  Widget build(BuildContext context) {
     return AppAssetImage(
      path: extension.fileIcon,
      width: size.w,
      height: size.w,
    );
  }
}