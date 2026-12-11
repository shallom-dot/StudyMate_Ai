import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/features/dashboard/Library/providers/recent_notes_provider.dart';
import 'package:studymate_ai/features/dashboard/profile/providers/study_statistics_provider.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/statistic_card.dart';

class StatisticsSection extends ConsumerWidget {
  const StatisticsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(recentNotesProvider).length;
    final statistics = ref.watch(studyStatisticsProvider);
    return Row(
      children: [
        Expanded(
          child: StatisticCard(value: '$notes', label: "Notes"),
        ),

        12.horizontalSpace,

        Expanded(
          child: StatisticCard(value: '${statistics.completedQuizzes}', label: "Quizzes"),
        ),

        12.horizontalSpace,

        Expanded(
          child: StatisticCard(value: '${statistics.averageScore}%', label: "Avg. Score"),
        ),
      ],
    );
  }
}
