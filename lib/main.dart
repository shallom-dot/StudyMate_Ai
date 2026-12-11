import 'dart:async';
import 'dart:io';

import 'package:device_preview/device_preview.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/onboarding/splash_screen.dart';
import 'package:studymate_ai/features/dashboard/profile/providers/app_settings_provider.dart';
import 'package:studymate_ai/firebase_options.dart';
import 'package:studymate_ai/gen/fonts.gen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
await FirebaseAppCheck.instance.activate(
  providerAndroid: kDebugMode
      ? const AndroidDebugProvider()
      : const AndroidPlayIntegrityProvider(),
  providerApple: kDebugMode
      ? const AppleDebugProvider()
      : const AppleAppAttestProvider(),
);
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    unawaited(ref.read(appSettingsProvider.notifier).load());
    final settings = ref.watch(appSettingsProvider);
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
                title: 'StudyMate AI',
                routes: AppRouter.routes,
                theme: ThemeData(
                  fontFamily: FontFamily.poppins,
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: AppColors.primary,
                    brightness: Brightness.light,
                  ).copyWith(
                    surface: AppColors.white,
                    onSurface: AppColors.primaryText,
                    onSurfaceVariant: AppColors.grey,
                    outlineVariant: AppColors.borderLine,
                    surfaceContainerHighest: AppColors.background,
                  ),
                  useMaterial3: true,
                ),
                darkTheme: ThemeData(
                  fontFamily: FontFamily.poppins,
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: AppColors.primary,
                    brightness: Brightness.dark,
                  ),
                  scaffoldBackgroundColor: const Color(0xFF111827),
                  appBarTheme: const AppBarTheme(
                    backgroundColor: Color(0xFF111827),
                    foregroundColor: Colors.white,
                  ),
                  useMaterial3: true,
                ),
                themeMode: settings.darkMode ? ThemeMode.dark : ThemeMode.light,
                home: const SplashScreen(),
                debugShowCheckedModeBanner: false,
                builder: (context, child) => SafeArea(
                  top: false,
                  // `dart:io` platform checks are not supported on web.
                  bottom: !kIsWeb && Platform.isIOS ? false : true,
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
