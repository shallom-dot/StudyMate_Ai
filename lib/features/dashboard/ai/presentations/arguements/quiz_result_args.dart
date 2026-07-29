import 'package:file_picker/file_picker.dart';

import '../models/quiz_model.dart';

class QuizResultScreenArgs {
  final PlatformFile file;
  final QuizModel quiz;
  final List<int?> userAnswers;
  final int score;

  const QuizResultScreenArgs({
    required this.file,
    required this.quiz,
    required this.userAnswers,
    required this.score,
  });
}