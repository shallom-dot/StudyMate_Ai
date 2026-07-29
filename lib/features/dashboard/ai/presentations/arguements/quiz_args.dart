import 'package:file_picker/file_picker.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/quiz_model.dart';

class QuizScreenArgs {
  final PlatformFile file;
  final QuizModel quiz;

  const QuizScreenArgs({
    required this.file,
    required this.quiz,
  });
}