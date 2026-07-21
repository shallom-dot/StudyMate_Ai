import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class StudyMateBottomNav extends StatelessWidget {
  const StudyMateBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _NavItem(
            label: 'Home',
            iconPath: Assets.svgs.home.path,
            selected: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            label: 'Library',
            iconPath: Assets.svgs.library.path,
            selected: currentIndex == 1,
            onTap: () => onTap(1),
          ),
          _NavItem(
            label: 'AI Tutor',
            iconPath: Assets.svgs.ai.path,
            selected: currentIndex == 2,
            onTap: () => onTap(2),
          ),
          _NavItem(
            label: 'Profile',
            iconPath: Assets.svgs.person.path,
            selected: currentIndex == 3,
            onTap: () => onTap(3),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.iconPath,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String iconPath;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final primary = AppColors.primary;

    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(
          horizontal: selected ? 14.w : 10.w,
          vertical: 10.h,
        ),
        decoration: BoxDecoration(
          color: selected
              ? primary.withValues(alpha: .12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSvgIcon(
              path: iconPath,
              width: 22.w,
              height: 22.h,
              color: selected ? primary : AppColors.grey,
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              child: selected
                  ? Row(
                      children: [
                        8.horizontalSpace,
                        Text(
                          label,
                          style: context.textTheme.s14w600.copyWith(
                            color: primary,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}