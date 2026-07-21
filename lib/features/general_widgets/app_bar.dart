import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';


class AppCustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppCustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.trailing,
    this.onBackPressed,
    this. textStyle,
  });

  final String title;
  final bool showBackButton;
  final Widget? trailing;
  final VoidCallback? onBackPressed;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,

      leading: showBackButton
          ? Padding(
              padding: EdgeInsets.only(left: 16.w),
              child: IconButton(
                onPressed:
                    onBackPressed ?? () => context.pop(),
                icon:  Icon(
                  size: 20.h,
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.primaryText,
                ),
              ),
            )
          : null,

      title: Text(
        title,
        style: textStyle ?? context.textTheme.s20w600
      ),

      actions: [
        if (trailing != null)
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Center(child: trailing),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(64.h);
}