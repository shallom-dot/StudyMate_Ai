import 'package:flutter/material.dart';
import 'package:studymate_ai/features/dashboard/Library/pages/library.dart';
import 'package:studymate_ai/features/dashboard/ai/ai_screen.dart';
import 'package:studymate_ai/features/dashboard/bottomNav/main_screen.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/pages/upload_lecture_note.dart';
import 'package:studymate_ai/features/dashboard/profile/profile.dart';
import 'package:studymate_ai/features/login/login.dart';
import 'package:studymate_ai/features/onboarding/onboarding.dart';
import 'package:studymate_ai/features/onboarding/splash_screen.dart';

class AppRouter {
   static const String onboarding = '/onboarding';
   static const String splashScreen = '/splashScreen';
   static const String login = '/login';
   static const String home = '/home';
   static const String aiScreen = '/aiScreen';
   static const String library = 'library';
   static const String profile = 'profile';
   static const String uploadLectureNote = '/uploadLectureNote';



 static final Map<String, Widget Function(BuildContext)> routes = {
   onboarding: (context) => const Onboarding(),
   splashScreen: (context) => const SplashScreen(),
   login: (context) => const LoginScreen(),
   home: (context) => const MainScreen(),
   aiScreen: (context) => const AiScreen(),
   library: (context) => const LibraryScreen(),
   profile: (context) => const ProfileScreen(),
   uploadLectureNote: (context) => const UploadLectureNote()
};
}