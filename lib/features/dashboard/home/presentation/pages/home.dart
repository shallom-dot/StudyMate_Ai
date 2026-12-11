import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/Library/providers/recent_notes_provider.dart';
import 'package:studymate_ai/features/dashboard/Library/models/recent_notes_model.dart';
import 'package:studymate_ai/features/dashboard/Library/widgets/recent_notes_section.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/widgets/upload_new_note.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/features/general_widgets/app_textfield.dart';
import 'package:studymate_ai/features/services/providers/auth_providers.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(ref.read(recentNotesProvider.notifier).load());
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openNote(RecentNoteModel note) async {
    try {
      final file = await ref.read(recentNotesProvider.notifier).loadFile(note);
      if (!mounted) return;
      await context.pushNamed(AppRouter.processingScreen, arguments: file);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open this saved note.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateChangesProvider).value;
    final fullName = user?.displayName?.trim() ?? '';
    final firstName = fullName.isNotEmpty ? fullName.split(' ').first : 'there';
    final recentNotes = ref.watch(recentNotesProvider);
    final query = _searchQuery.trim().toLowerCase();
    final matchingNotes = recentNotes.where((note) {
      return note.title.toLowerCase().contains(query) ||
          note.extension.contains(query);
    }).toList();
    final visibleNotes = query.isEmpty
        ? recentNotes.take(3).toList()
        : matchingNotes;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
                          'Hello, $firstName',
                          style: context.textTheme.s24w600.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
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
                      color: Theme.of(context).colorScheme.onSurface,
                      height: 1.5,
                    ),
                  ),
                ),
                16.verticalSpace,
                AppFormField(
                  // padding:  Padding(padding: EdgeInsets.zero),
                  controller: _searchController,
                  hintText: 'Search notes...',
                  onChange: (value) => setState(() => _searchQuery = value),
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  prefixIcon: Icon(
                    Icons.search,
                    color: Theme.of(context).colorScheme.outlineVariant,
                    size: 20.w,
                  ),
                  suffixIcon: query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Clear search',
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                          icon: Icon(Icons.close, size: 18.w),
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
                  notes: visibleNotes,
                  title: query.isEmpty ? 'Recent Notes' : 'Search Results',
                  emptyMessage: query.isEmpty
                      ? 'Your uploaded notes will appear here.'
                      : 'No uploaded notes match "$query".',
                  onSeeAll: () => context.pushNamed(AppRouter.library),
                  onNoteTap: _openNote,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
