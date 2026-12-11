import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
       
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20.w,
            24.h,
            20.w,
            36.h,
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 44.r,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 40.r,
                  backgroundColor: const Color(0xffE8EEFF),
                  child: Icon(
                    Icons.person,
                    size: 42.sp,
                    color: AppColors.primary,
                  ),
                ),
              ),

              16.verticalSpace,

              Text(
                "Roseline Oladiran",
                style: context.textTheme.s22w700.copyWith(
                  color: Colors.white,
                ),
              ),

              6.verticalSpace,

              Text(
                "roseline@example.com",
                style: context.textTheme.s14w400.copyWith(
                  color: Colors.white.withValues(alpha: .85),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}