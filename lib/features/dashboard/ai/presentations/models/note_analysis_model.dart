import 'package:studymate_ai/features/dashboard/ai/presentations/models/flashcard_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/quiz_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/sumarry_model.dart';

class NoteAnalysisModel {
  final SummaryModel summary;
  final QuizModel quiz;
  final List<FlashcardModel> flashcards;

  const NoteAnalysisModel({
    required this.summary,
    required this.quiz,
    required this.flashcards,
  });

  static const dummy = NoteAnalysisModel(
    summary: SummaryModel(
      summary:
          "Data structures are specialized ways of organizing and storing data efficiently. They improve algorithm performance and make applications easier to maintain.",

      keyPoints: [
        "Data structures organize data efficiently.",
        "Arrays store elements sequentially.",
        "Linked lists allow dynamic memory allocation.",
        "Trees enable fast searching and sorting.",
        "Graphs model relationships between objects.",
      ],

      definitions: [
        DefinitionModel(
          title: "Array",
          description:
              "A collection of elements stored in contiguous memory locations.",
        ),
        DefinitionModel(
          title: "Stack",
          description:
              "A Last-In First-Out (LIFO) linear data structure.",
        ),
        DefinitionModel(
          title: "Queue",
          description:
              "A First-In First-Out (FIFO) linear data structure.",
        ),
      ],
    ),

    quiz: QuizModel.dummy,
    flashcards: [
      FlashcardModel(
        front: "What is an Array?",
        back:
            "A collection of elements stored sequentially in contiguous memory.",
      ),
      FlashcardModel(
        front: "What is a Stack?",
        back:
            "A Last-In First-Out (LIFO) data structure.",
      ),
      FlashcardModel(
        front: "What is a Queue?",
        back:
            "A First-In First-Out (FIFO) data structure.",
      ),
    ],
  );
}