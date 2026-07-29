import 'package:file_picker/file_picker.dart';

import '../models/quiz_model.dart';

class ReviewAnswersArgs {

  final PlatformFile file;

  final QuizModel quiz;

  final List<int?> userAnswers;

  const ReviewAnswersArgs({
    required this.file,
    required this.quiz,
    required this.userAnswers,
  });

}