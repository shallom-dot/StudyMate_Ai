import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'Skip',
                        style: context.textTheme.s16w600.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    20.verticalSpace,

                    Text(
                      'Your Personal \nAI Study Assistant',
                      style: context.textTheme.s30w600.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                        letterSpacing: 0,
                        height: 1.5,
                      ),
                    ),
                    12.verticalSpace,

                    SizedBox(
                      width: 300.w,
                      child: Text(
                        'Upload your notes, get summaries, generate quizzes and ask anything about your lectures.',
                        style: context.textTheme.s18w500.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          height: 1.5,
                        ),
                      ),
                    ),
                    30.verticalSpace,

                    Center(child: Assets.images.qz.image(width: 300.w,
                   
                    )),
                  ],
                ),
              ),

              AppButton(
                text: 'Next',
                backgroundColor: AppColors.primary,
                onPressed: () {
                  context.pushNamed(AppRouter.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
