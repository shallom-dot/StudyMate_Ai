import 'package:flutter/material.dart';
import 'package:studymate_ai/features/dashboard/Library/pages/library.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/pages/ai_screen.dart';
import 'package:studymate_ai/features/dashboard/bottomNav/studymate_bottomnav.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/pages/home.dart';
import 'package:studymate_ai/features/dashboard/profile/profile.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final pages = const [
    HomeScreen(),
    LibraryScreen(),
    AIScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: StudyMateBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() => currentIndex = index);
        },
      ),
    );
  }
}