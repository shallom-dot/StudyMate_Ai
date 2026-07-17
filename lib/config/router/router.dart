import 'package:flutter/material.dart';
import 'package:studymate_ai/features/login/login.dart';
import 'package:studymate_ai/features/onboarding/onboarding.dart';
import 'package:studymate_ai/features/onboarding/splash_screen.dart';

class AppRouter {
   static const String onboarding = '/onboarding';
   static const String splashScreen = '/splashScreen';
   static const String login = '/login';



 static final Map<String, Widget Function(BuildContext)> routes = {
   onboarding: (context) => const Onboarding(),
   splashScreen: (context) => const SplashScreen(),
   login: (context) => const LoginScreen()
};
}