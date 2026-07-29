import 'package:studymate_ai/features/dashboard/ai/presentations/models/quiz_model.dart';

class QuizState {
  final QuizModel quiz;

  final int currentQuestion;

  final int score;

  final bool answered;

  final int? selectedAnswer;

  final List<int?> userAnswers;

  const QuizState({
    required this.quiz,
    required this.currentQuestion,
    required this.score,
    required this.answered,
    required this.selectedAnswer,
    required this.userAnswers,
  });

  QuizQuestionModel get question =>
      quiz.questions[currentQuestion];

  bool get isFinished =>
      currentQuestion >= quiz.questions.length - 1;

  QuizState copyWith({
    QuizModel? quiz,
    int? currentQuestion,
    int? score,
    bool? answered,
    int? selectedAnswer,
    List<int?>? userAnswers,
  }) {
    return QuizState(
      quiz: quiz ?? this.quiz,
      currentQuestion:
          currentQuestion ?? this.currentQuestion,
      score: score ?? this.score,
      answered: answered ?? this.answered,
      selectedAnswer:
          selectedAnswer ?? this.selectedAnswer,
      userAnswers:
          userAnswers ?? this.userAnswers,
    );
  }
}