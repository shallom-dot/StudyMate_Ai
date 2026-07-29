class QuizModel {
  final List<QuizQuestionModel> questions;

  const QuizModel({
    required this.questions,
  });

  static const dummy = QuizModel(
  questions: [
    QuizQuestionModel(
      question: "Which data structure follows FIFO?",
      options: [
        "Stack",
        "Queue",
        "Tree",
        "Graph",
      ],
      answerIndex: 1,
      explanation:
          "Queues follow the First In First Out (FIFO) principle.",
    ),

    QuizQuestionModel(
      question:
          "Which data structure stores elements sequentially in memory?",
      options: [
        "Array",
        "Graph",
        "Queue",
        "Tree",
      ],
      answerIndex: 0,
      explanation:
          "Arrays store elements in contiguous memory locations.",
    ),

    QuizQuestionModel(
      question:
          "Which structure is best for hierarchical relationships?",
      options: [
        "Tree",
        "Queue",
        "Stack",
        "Array",
      ],
      answerIndex: 0,
      explanation:
          "Trees naturally represent hierarchical data.",
    ),
  ],
);
}

class QuizQuestionModel {
  final String question;
  final List<String> options;
  final int answerIndex;
   final String? explanation;

  const QuizQuestionModel({
    required this.question,
    required this.options,
    required this.answerIndex,
    this.explanation
  });
}