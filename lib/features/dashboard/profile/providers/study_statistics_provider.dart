import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

final studyStatisticsProvider =
    NotifierProvider<StudyStatisticsNotifier, StudyStatistics>(
  StudyStatisticsNotifier.new,
);

class StudyStatistics {
  const StudyStatistics({
    this.completedQuizzes = 0,
    this.correctAnswers = 0,
    this.totalQuestions = 0,
  });

  final int completedQuizzes;
  final int correctAnswers;
  final int totalQuestions;

  int get averageScore => totalQuestions == 0
      ? 0
      : (correctAnswers / totalQuestions * 100).round();
}

class StudyStatisticsNotifier extends Notifier<StudyStatistics> {
  bool _loaded = false;
  Future<void>? _loadFuture;

  @override
  StudyStatistics build() => const StudyStatistics();

  Future<void> load() {
    if (_loaded) return Future<void>.value();
    return _loadFuture ??= _loadFromDisk();
  }

  Future<void> _loadFromDisk() async {
    try {
      if (kIsWeb) return;
      final file = await _statisticsFile();
      if (!await file.exists()) return;

      final data = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      state = StudyStatistics(
        completedQuizzes: (data['completedQuizzes'] as num?)?.toInt() ?? 0,
        correctAnswers: (data['correctAnswers'] as num?)?.toInt() ?? 0,
        totalQuestions: (data['totalQuestions'] as num?)?.toInt() ?? 0,
      );
      _loaded = true;
    } catch (error) {
      debugPrint('Could not load study statistics: $error');
    } finally {
      _loadFuture = null;
    }
  }

  Future<void> recordQuiz({required int score, required int questionCount}) async {
    await load();
    if (questionCount <= 0) return;

    state = StudyStatistics(
      completedQuizzes: state.completedQuizzes + 1,
      correctAnswers:
          state.correctAnswers + score.clamp(0, questionCount).toInt(),
      totalQuestions: state.totalQuestions + questionCount,
    );
    _loaded = true;

    if (kIsWeb) return;
    try {
      final file = await _statisticsFile();
      await file.writeAsString(
        jsonEncode({
          'completedQuizzes': state.completedQuizzes,
          'correctAnswers': state.correctAnswers,
          'totalQuestions': state.totalQuestions,
        }),
        flush: true,
      );
    } catch (error) {
      // Keep the completed quiz flow usable even if local storage is unavailable.
      debugPrint('Could not save study statistics: $error');
    }
  }

  Future<File> _statisticsFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}${Platform.pathSeparator}studymate_statistics.json');
  }
}
