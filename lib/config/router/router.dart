import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:studymate_ai/features/dashboard/Library/pages/library.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/chat_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/quiz_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/quiz_result_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/quiz_review_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/arguements/summary_screen_args.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/pages/ai_screen.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/pages/processing_screen.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/pages/quiz_result.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/pages/quiz_screen.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/pages/review_answer_screen.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/pages/summary_screen.dart';
import 'package:studymate_ai/features/dashboard/bottomNav/main_screen.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/pages/upload_lecture_note.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/pages/about_us.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/pages/help_screen.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/pages/profile.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/pages/settings.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/pages/study_reminder.dart';
import 'package:studymate_ai/features/login/reset_password.dart';
import 'package:studymate_ai/features/login/login.dart';
import 'package:studymate_ai/features/onboarding/onboarding.dart';
import 'package:studymate_ai/features/onboarding/splash_screen.dart';
import 'package:studymate_ai/features/signup/pages/signup.dart';

class AppRouter {
  static const String onboarding = '/onboarding';
  static const String splashScreen = '/splashScreen';
  static const String login = '/login';
  static const String home = '/home';
  static const String library = 'library';
  static const String profile = 'profile';
  static const String uploadLectureNote = '/uploadLectureNote';
  static const String processingScreen = '/processingScreen';
  static const String summaryScreen = '/summaryScreen';
  static const String quizScreen = '/quizScreen';
  static const String quizResult = '/quizResult';
  static const reviewAnswers = "/reviewAnswers";
  static const aiScreen = "/aiScreen";
  static const String setting = '/setting';
  static const String reminders = '/reminders';
  static const String help = '/help';
  static const String aboutUs = '/aboutUs';
  static const String signUp = '/signUp';
  static const String resetPassword = '/resetPassword';

  static final Map<String, Widget Function(BuildContext)> routes = {
    onboarding: (context) => const Onboarding(),
    splashScreen: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    home: (context) => const MainScreen(),
    library: (context) => const LibraryScreen(),
    profile: (context) => const ProfileScreen(),
    uploadLectureNote: (context) => const UploadLectureNote(),
    processingScreen: (context) {
      final file = ModalRoute.of(context)!.settings.arguments as PlatformFile;
      return ProcessingScreen(file: file);
    },
    summaryScreen: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as SummaryScreenArgs;
      return SummaryScreen(file: args.file, summary: args.summary);
    },
    quizScreen: (context) {
      final args = ModalRoute.of(context)!.settings.arguments as QuizScreenArgs;
      return QuizScreen(file: args.file, quiz: args.quiz);
    },
    quizResult: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as QuizResultScreenArgs;
      return QuizResultScreen(
        file: args.file,
        quiz: args.quiz,
        userAnswers: args.userAnswers,
        score: args.score,
      );
    },
    reviewAnswers: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as ReviewAnswersArgs;
      return ReviewAnswersScreen(
        file: args.file,
        quiz: args.quiz,
        userAnswers: args.userAnswers,
      );
    },
    aiScreen: (context) {
      final args = ModalRoute.of(context)!.settings.arguments as ChatScreenArgs;
      return AIScreen(file: args.file, summary: args.summary);
    },
    setting: (context) => SettingsScreen(),
    reminders: (context) => StudyRemindersScreen(),
    help: (context) => HelpScreen(),
    aboutUs: (context) => AboutStudyMateScreen(),
    signUp: (context) => SignUpScreen(),
    resetPassword: (context) => const ResetPasswordScreen(),
  };
}
