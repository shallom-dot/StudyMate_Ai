import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/app_info_card.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class UploadFeaturesSection extends StatelessWidget {
  const UploadFeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Unlock AI-powered study tools", style: context.textTheme.s18w600),
      
          SizedBox(height: 8.h),
      
          Text(
            "Upload once and let StudyMate help you learn smarter.",
            style: context.textTheme.s14w400.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
      
          SizedBox(height: 24.h),
      
          Row(
            children: const [
              Expanded(
                child: _FeatureCard(
                  icon: Icons.summarize_outlined,
                  title: "Summary",
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _FeatureCard(
                  icon: Icons.style_outlined,
                  title: "Flashcards",
                ),
              ),
            ],
          ),
      
          SizedBox(height: 12.h),
      
          Row(
            children: const [
              Expanded(
                child: _FeatureCard(icon: Icons.quiz_outlined, title: "Quiz"),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _FeatureCard(
                  icon: Icons.auto_awesome_outlined,
                  title: "AI Chat",
                ),
              ),
            ],
          ),
      16.verticalSpace,
          InfoCard(
            svg: Assets.svgs.sparkles.path,
            title: "Unlock AI-powered Study Tools",
            description:
                "Upload your lecture note once and StudyMate will generate summaries, flashcards, quizzes and AI chat.",
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          width: 0.55,
          color: AppColors.primary)
      ),
      child: Column(
        children: [
          Container(
            width: 42.w,
            height: 42..h,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: .08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 22.sp),
          ),

         12.verticalSpace,

          Text(title, style: context.textTheme.s14w400),
        ],
      ),
    );
  }
}
