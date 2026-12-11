import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/Library/models/recent_notes_model.dart';
import 'package:studymate_ai/features/dashboard/Library/providers/recent_notes_provider.dart';
import 'package:studymate_ai/features/dashboard/Library/widgets/recent_notes_card.dart';
import 'package:studymate_ai/features/general_widgets/app_bar.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  Future<void> _openNote(
    BuildContext context,
    WidgetRef ref,
    RecentNoteModel note,
  ) async {
    try {
      final file = await ref.read(recentNotesProvider.notifier).loadFile(note);
      if (!context.mounted) return;
      await context.pushNamed(AppRouter.processingScreen, arguments: file);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open this saved note.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(recentNotesProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: const AppCustomAppBar(title: 'Library'),
      body: notes.isEmpty
          ? Center(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Text(
                  'No uploaded notes yet. Upload a lecture note and it will appear here.',
                  textAlign: TextAlign.center,
                  style: context.textTheme.s15w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            )
          : ListView.separated(
              padding: EdgeInsets.all(20.w),
              itemCount: notes.length,
              separatorBuilder: (_, __) => 12.verticalSpace,
              itemBuilder: (context, index) {
                final note = notes[index];
                return RecentNoteCard(
                  note: note,
                  onTap: () => _openNote(context, ref, note),
                );
              },
            ),
    );
  }
}
