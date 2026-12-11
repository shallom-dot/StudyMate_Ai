import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';

class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.showArrow = true,
    this.isDestructive = false,
  });

  final String title;
  final Widget icon;
  final VoidCallback onTap;
  final bool showArrow;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final Color color = isDestructive
        ? AppColors.error
        : (context.textTheme.s15w500.color ??
            Theme.of(context).colorScheme.onSurface);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: Row(
          children: [
            icon,

            16.horizontalSpace,

            Expanded(
              child: Text(
                title,
                style: context.textTheme.s15w500.copyWith(color: color),
              ),
            ),

            if (showArrow)
              Icon(
                Icons.chevron_right_rounded,
                size: 20.sp,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
          ],
        ),
      ),
    );
  }
}
