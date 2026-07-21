import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/Library/models/recent_notes_model.dart';
import 'package:studymate_ai/features/dashboard/Library/widgets/recent_notes_section.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/widgets/upload_new_note.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/features/general_widgets/app_textfield.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  // String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Hello, Roseline',
                          style: context.textTheme.s24w600.copyWith(
                            color: AppColors.lightBlack,
                            letterSpacing: 0,
                            height: 1.5,
                          ),
                        ),
                        5.horizontalSpace,
                        Text('👋', style: context.textTheme.s20w500),
                      ],
                    ),
                    Container(
                      height: 40.h,
                      width: 40.w,
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: AppSvgIcon(
                          path: Assets.svgs.notification.path,
                          width: 24.w,
                          height: 24.h,
                          color: AppColors.primaryDark1,
                        ),
                      ),
                    ),
                  ],
                ),
                2.verticalSpace,
                SizedBox(
                  width: 300.w,
                  child: Text(
                    'Ready to learn something new?',
                    style: context.textTheme.s14w400.copyWith(
                      color: AppColors.primaryText,
                      height: 1.5,
                    ),
                  ),
                ),
                16.verticalSpace,
                AppFormField(
                  // padding:  Padding(padding: EdgeInsets.zero),
                  controller: _searchController,
                  hintText: 'Search notes...',
                  backgroundColor: AppColors.white,
                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColors.borderLine,
                    size: 20.w,
                  ),
                ),
                UploadNoteCard(
                  onTap: () {
                    context.pushNamed(AppRouter.uploadLectureNote);
                  },
                  onAddPressed: () {
                    context.pushNamed(AppRouter.uploadLectureNote);
                  },
                ),
                16.verticalSpace,
                RecentNotesSection(
                  onSeeAll: () {},
            
                  notes: [
                    RecentNoteModel(
                      title: "Data Structures Lecture 3",
                      date: "Today, 10:30 AM",
                      icon: Assets.images.acrobat.image(),
                    ),
            
                    RecentNoteModel(
                      title: "OOP Concepts",
                      date: "Yesterday",
                      icon: Assets.images.doc.image()
                    ),
            
                    RecentNoteModel(
                      title: "Database Systems",
                      date: "May 10, 2024",
                      icon: Assets.images.powerPoint.image()
                    ),
                     RecentNoteModel(
                      title: "Animations",
                      date: "Yesterday",
                      icon: Assets.images.word.image()
                    ),
                     RecentNoteModel(
                      title: "Database Systems3",
                      date: "May 10, 2024",
                      icon: Assets.images.markdownIcon.image()
                    ),
                     RecentNoteModel(
                      title: "JSON Concepts",
                      date: "Yesterday",
                      icon: Assets.images.text.image()
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
