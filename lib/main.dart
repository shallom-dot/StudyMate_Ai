import 'dart:io';

import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/onboarding/splash_screen.dart';
import 'package:studymate_ai/gen/fonts.gen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, c) {
        return DevicePreview(
          enabled: kDebugMode,
          builder: (context) {
            return GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                FocusScope.of(context).requestFocus(FocusNode());
              },

              child: MaterialApp(
                title: 'Flutter Demo',
                routes: AppRouter.routes,
                theme: ThemeData(
                  fontFamily: FontFamily.poppins,
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: AppColors.primary,
                  ),
                  useMaterial3: true,
                ),
                home: const SplashScreen(),
                debugShowCheckedModeBanner: false,
                builder: (context, child) => SafeArea(
                  top: false,
                  bottom: Platform.isIOS ? false : true,
                  child: child!,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
