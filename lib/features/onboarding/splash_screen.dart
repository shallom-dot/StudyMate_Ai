// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:studymate_ai/config/utils/colors.dart';
// import 'package:studymate_ai/gen/assets.gen.dart';

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               AppColors.primary,
//               AppColors.primaryDark,
//             ],
//           ),
//         ),
//         child: Stack(
//           children: [
//             /// Decorative stars
//             const Positioned(top: 80, left: 50, child: _Star()),
//             const Positioned(top: 120, right: 60, child: _Star()),
//             const Positioned(top: 180, right: 100, child: _Star()),
//             const Positioned(bottom: 250, left: 40, child: _Star()),
//             const Positioned(bottom: 180, right: 70, child: _Star()),

//             Center(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     width: 120.w,
//                     height: 120.w,
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(.12),
//                       borderRadius: BorderRadius.circular(28),
//                       border: Border.all(
//                         color: Colors.white.withOpacity(.18),
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(.12),
//                           blurRadius: 30,
//                           offset: const Offset(0, 12),
//                         ),
//                       ],
//                     ),
//                     child:  Assets.images.appLogo.image(
//                       height: 60.63.h),

//                   ),

//                       10.verticalSpace,

//                   Text(
//                     "StudyMate AI",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 30.sp,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),

//                   SizedBox(height: 8.h),

//                   Text(
//                     "Your AI Study Companion",
//                     style: TextStyle(
//                       color: Colors.white70,
//                       fontSize: 16.sp,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child:  Assets.images.openbook.image(
//                       height: 100.63.h,
//                       width: 200.63.w
//                       ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _Star extends StatelessWidget {
//   const _Star();

//   @override
//   Widget build(BuildContext context) {
//     return Icon(
//       Icons.auto_awesome,
//       color: Colors.white.withOpacity(.75),
//       size: 12,
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/widgets/arc_painter.dart';
import 'package:studymate_ai/features/widgets/twinkle_star.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> floatingAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    floatingAnimation = Tween<double>(
      begin: -8,
      end: 8,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      context.pushNamed(AppRouter.onboarding);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              const Positioned(
                top: 30,
                right: 90,
                child: TwinkleStar(size: 12, delay: 300),
              ),

              const Positioned(
                top: 60,
                right: 40,
                child: TwinkleStar(size: 14, delay: 500),
              ),
              const Positioned(
                top: 90,
                right: 80,
                child: TwinkleStar(size: 6, delay: 300),
              ),
              const Positioned(
                bottom: 200,
                left: 45,
                child: TwinkleStar(size: 6, delay: 0),
              ),
              const Positioned(
                bottom: 150,
                left: 60,
                child: TwinkleStar(size: 10, delay: 10),
              ),
              const Positioned(
                bottom: 180,
                left: 120,
                child: TwinkleStar(size: 10, delay: 0),
              ),
              const Positioned(
                bottom: 270,
                right: 150,
                child: TwinkleStar(size: 14, delay: 700),
              ),
              const Positioned(
                bottom: 300,
                right: 90,
                child: TwinkleStar(size: 10, delay: 500),
              ),

              const Positioned(
                bottom: 230,
                right: 50,
                child: TwinkleStar(size: 10, delay: 300),
              ),

              const Positioned(
                bottom: 150,
                right: 100,
                child: TwinkleStar(size: 14, delay: 200),
              ),

              /// Main Content
              Center(
                child: AnimatedBuilder(
                  animation: floatingAnimation,
                  builder: (_, child) {
                    return Transform.translate(
                      offset: Offset(0, floatingAnimation.value),
                      child: child,
                    );
                  },
                  child: Center(
                    child: Column(
                      children: [
                        150.verticalSpace,
                        Container(
                          width: 120.w,
                          height: 120.w,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: .12),
                            borderRadius: BorderRadius.circular(30.r),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: .15),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: .18),
                                blurRadius: 25,
                                offset: const Offset(0, 15),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Assets.images.appLogo.image(width: 120.w),
                          ),
                        ),

                        30.verticalSpace,

                        Text(
                          "StudyMate AI",
                          style: context.textTheme.s40w600.copyWith(
                            color: AppColors.lightgrey,
                          ),
                        ),

                        8.verticalSpace,

                        Text(
                          "Your AI Study Companion",
                           style: context.textTheme.s20w400.copyWith(
                            color: AppColors.lightgrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              40.verticalSpace,

              /// Glow
              Positioned(
                bottom: 305.h,
                left: 0,
                right: 0,
                child: TweenAnimationBuilder(
                  tween: Tween(begin: .9, end: 1.15),
                  duration: const Duration(seconds: 2),
                  curve: Curves.easeInOut,
                  builder: (_, double value, child) {
                    return Transform.scale(scale: value, child: child);
                  },
                  onEnd: () {},
                  child: Center(
                    child: Container(
                      width: 170.w,
                      height: 110.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withValues(alpha: .20),
                            blurRadius: 90,
                            spreadRadius: 35,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              /// Dotted Arcs
              Positioned(
                bottom: 80.h,
                left: 0,
                right: 0,
                child: Center(
                  child: SizedBox(
                    width: 100.w,
                    height: 70.h,
                    child: CustomPaint(painter: ArcPainter()),
                  ),
                ),
              ),

              /// Book
              Positioned(
                bottom: 0,
                left: 20,
                right: 0,
                child: Center(
                  child: Assets.images.openbook.image(
                    width: 200.w,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
