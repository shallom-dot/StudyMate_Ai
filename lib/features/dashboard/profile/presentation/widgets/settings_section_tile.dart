import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, 
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: Text(
          title,
          style: context.textTheme.s18w600,
        ),
      ),
    );
  }
}