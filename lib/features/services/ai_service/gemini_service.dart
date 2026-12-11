import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:xml/xml.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/flashcard_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/quiz_model.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/sumarry_model.dart';

class GeminiService {
  static const _modelName = 'gemini-3.8-flash';
  static const _fastModelName = 'gemini-3.5-flash-lite';
  static const _timeout = Duration(seconds: 60);

  GenerativeModel _build(Schema schema, {String modelName = _modelName}) =>
      FirebaseAI.googleAI().generativeModel(
        model: modelName,
        generationConfig: GenerationConfig(
          responseMimeType: 'application/json',
          responseSchema: schema,
        ),
      );

  Content _content(PlatformFile file, String prompt) {
    final bytes = file.bytes;
    if (bytes == null) {
      throw Exception('Could not read the file. Please pick it again.');
    }

    final extension = (file.extension ?? '').toLowerCase();
    if (extension == 'pdf') {
      return Content.multi([
        TextPart(prompt),
        InlineDataPart('application/pdf', bytes),
      ]);
    }

    final text = switch (extension) {
      'txt' || 'md' => utf8.decode(bytes, allowMalformed: true),
      'docx' => _extractOfficeText(bytes, 'word/document.xml'),
      'pptx' => _extractPowerPointText(bytes),
      _ => throw Exception(
          'This file type is not supported. Use PDF, DOCX, PPTX, TXT, or MD.',
        ),
    };

    if (text.trim().isEmpty) {
      throw Exception('No readable text was found in this document.');
    }

    return Content.multi([
      TextPart('$prompt\n\nDocument:\n$text'),
    ]);
  }

  String _extractOfficeText(List<int> bytes, String xmlPath) {
    final archive = ZipDecoder().decodeBytes(bytes);
    final xmlFile = archive.findFile(xmlPath);
    if (xmlFile == null) {
      throw Exception('Could not read text from this Office document.');
    }
    return _textFromXml(xmlFile.content);
  }

  String _extractPowerPointText(List<int> bytes) {
    final archive = ZipDecoder().decodeBytes(bytes);
    final slideFiles = archive.files
        .where((file) =>
            file.isFile &&
            file.name.startsWith('ppt/slides/slide') &&
            file.name.endsWith('.xml'))
        .toList()
      ..sort((a, b) => a.name.compareTo(b.name));

    if (slideFiles.isEmpty) {
      throw Exception('Could not read slides from this PowerPoint file.');
    }
    return slideFiles.map((file) => _textFromXml(file.content)).join('\n');
  }

  String _textFromXml(List<int> bytes) {
    final document = XmlDocument.parse(utf8.decode(bytes, allowMalformed: true));
    return document.descendants
        .whereType<XmlElement>()
        .where((element) => element.name.local == 't')
        .map((element) => element.innerText)
        .join(' ');
  }

  Future<String> askAboutNote({
    required PlatformFile file,
    required String question,
    SummaryModel? summary,
    List<String> conversationHistory = const [],
  }) async {
    final model = FirebaseAI.googleAI().generativeModel(
      model: _fastModelName,
    );
    final history = conversationHistory.isEmpty
        ? ''
        : '\n\nConversation so far:\n${conversationHistory.join('\n')}';
    final hasAssistantReply = conversationHistory.any(
      (turn) => turn.startsWith('StudyMate:'),
    );
    final introductionInstruction = hasAssistantReply
        ? 'This is a continuing conversation. Do not greet the student, '
            'introduce yourself, repeat your role, or restate earlier answers. '
            'Answer the latest question directly.'
        : 'This is the first reply. Briefly introduce yourself as StudyMate, '
            'then answer the question.';
    final definitions = summary == null
        ? ''
        : summary.definitions
            .map((item) => '${item.title}: ${item.description}')
            .join('; ');
    final noteContext = summary == null
        ? ''
        : '\n\nLecture summary:\n${summary.summary}\n'
            'Key points: ${summary.keyPoints.join('; ')}\n'
            'Definitions: $definitions';
    final prompt =
        'You are StudyMate, a helpful study assistant. $introductionInstruction '
        'Answer clearly and simply. Use the lecture notes first. If the notes '
        'do not contain the answer, do not refuse just because it is outside '
        'the notes: answer using your general knowledge and begin that part '
        'with "Outside the notes:". Never present general knowledge as if it '
        'came from the lecture. If you are unsure, say so. '
        '$noteContext$history\n\nStudent question: $question';
    final content = summary == null
        ? _content(file, prompt)
        : Content.multi([TextPart(prompt)]);
    final response = await _generateContentWithRetry(
      model,
      content,
      label: 'chat',
    );
    return _responseText(response).trim();
  }

  Future<Map<String, dynamic>> _run(
    GenerativeModel model,
    Content content,
    String label,
  ) async {
    final response = await _generateContentWithRetry(
      model,
      content,
      label: label,
    );
    final text = _responseText(response);
    return jsonDecode(text) as Map<String, dynamic>;
  }

  String _responseText(GenerateContentResponse response) {
    final text = response.text;
    if (text == null || text.trim().isEmpty) {
      throw Exception('The AI returned an empty response.');
    }
    return text;
  }

  Future<GenerateContentResponse> _generateContentWithRetry(
    GenerativeModel model,
    Content content, {
    required String label,
  }) async {
    await _requireWifiWhenEnabled();
    const maxAttempts = 3;
    for (var attempt = 1; attempt <= maxAttempts; attempt++) {
      final watch = Stopwatch()..start();
      try {
        final response =
            await model.generateContent([content]).timeout(_timeout);
        debugPrint('[$label] done in ${watch.elapsed.inSeconds}s');
        return response;
      } catch (e) {
        debugPrint('[$label] attempt $attempt failed after '
            '${watch.elapsed.inSeconds}s: $e');

        final errorMessage = e.toString().toLowerCase();
        final isRateLimit = errorMessage.contains('429') ||
            errorMessage.contains('resource_exhausted') ||
            errorMessage.contains('free_tier') ||
            errorMessage.contains('quota exceeded') ||
            errorMessage.contains('requests per minute limit exceeded');
        final retryable = isRateLimit ||
            errorMessage.contains('503') ||
            errorMessage.contains('unavailable') ||
            errorMessage.contains('overloaded') ||
            errorMessage.contains('too many requests');
        if (!retryable || attempt == maxAttempts) rethrow;

        await Future<void>.delayed(_retryDelay(errorMessage, attempt));
      }
    }
    throw StateError('Could not generate an AI response.');
  }

  Future<void> _requireWifiWhenEnabled() async {
    if (kIsWeb) return;

    final directory = await getApplicationDocumentsDirectory();
    final settingsFile = File(
      '${directory.path}${Platform.pathSeparator}studymate_settings.json',
    );
    var wifiOnly = true;
    if (await settingsFile.exists()) {
      final settings =
          jsonDecode(await settingsFile.readAsString()) as Map<String, dynamic>;
      wifiOnly = settings['wifiOnly'] as bool? ?? true;
    }
    if (!wifiOnly) return;

    final connections = await Connectivity().checkConnectivity();
    if (!connections.contains(ConnectivityResult.wifi)) {
      throw Exception(
        'Wi-Fi-only is enabled. Connect to Wi-Fi to generate or load study materials.',
      );
    }
  }

  Duration _retryDelay(String errorMessage, int attempt) {
    final retryAfter = RegExp(r'retry in\s+([\d.]+)\s*s')
        .firstMatch(errorMessage)
        ?.group(1);
    if (retryAfter != null) {
      final milliseconds = (double.parse(retryAfter) * 1000).ceil() + 1000;
      return Duration(milliseconds: milliseconds);
    }

    final isRateLimit = errorMessage.contains('429') ||
        errorMessage.contains('resource_exhausted') ||
        errorMessage.contains('free_tier') ||
        errorMessage.contains('quota exceeded') ||
        errorMessage.contains('requests per minute limit exceeded');
    return Duration(seconds: isRateLimit ? 21 * attempt : 2 * attempt);
  }

  // ---------- Call 1: summary (small and fast) ----------
  Future<SummaryModel> summarize(PlatformFile file) async {
    final model = _build(
      Schema.object(
        properties: {
          'summary': Schema.string(),
          'keyPoints': Schema.array(items: Schema.string()),
          'definitions': Schema.array(
            items: Schema.object(
              properties: {
                'title': Schema.string(),
                'description': Schema.string(),
              },
            ),
          ),
        },
      ),
      modelName: _fastModelName,
    );

    const prompt =
        'You are a study assistant. Read the lecture note and return JSON with: '
        '"summary" (concise 3-5 sentence overview), '
        '"keyPoints" (5-8 short strings), and '
        '"definitions" (3-6 terms, each with "title" and "description"). '
        'Use only information from the document.';

    final json = await _run(model, _content(file, prompt), 'summary');

    return SummaryModel(
      summary: (json['summary'] ?? '') as String,
      keyPoints: List<String>.from(json['keyPoints'] ?? const []),
      definitions: (json['definitions'] as List? ?? const [])
          .map((d) => DefinitionModel(
                title: (d['title'] ?? '') as String,
                description: (d['description'] ?? '') as String,
              ))
          .toList(),
    );
  }

  // ---------- Call 2: quiz + flashcards (runs in the background) ----------
  Future<({QuizModel quiz, List<FlashcardModel> flashcards})>
      generateStudyMaterials(PlatformFile file) async {
    final model = _build(
      Schema.object(
        properties: {
          'quiz': Schema.array(
            items: Schema.object(
              properties: {
                'question': Schema.string(),
                'options': Schema.array(items: Schema.string()),
                'answerIndex': Schema.integer(),
              },
            ),
          ),
          'flashcards': Schema.array(
            items: Schema.object(
              properties: {
                'front': Schema.string(),
                'back': Schema.string(),
              },
            ),
          ),
        },
      ),
      modelName: _fastModelName,
    );

    const prompt =
        'You are a study assistant. Read the lecture note and return JSON with: '
        '"quiz" (6 multiple-choice questions, each with "question", exactly 4 '
        '"options", and "answerIndex" as the 0-based index of the correct option), '
        'and "flashcards" (8 cards, each with "front" and "back"). '
        'Use only information from the document.';

    final json = await _run(model, _content(file, prompt), 'materials');

    final questions = <QuizQuestionModel>[];
    for (final q in (json['quiz'] as List? ?? const [])) {
      final options = List<String>.from(q['options'] ?? const []);
      final answerIndex = q['answerIndex'];
      if (options.length >= 2 &&
          answerIndex is int &&
          answerIndex >= 0 &&
          answerIndex < options.length) {
        questions.add(QuizQuestionModel(
          question: (q['question'] ?? '') as String,
          options: options,
          answerIndex: answerIndex,
        ));
      }
    }

    if (questions.isEmpty) {
      throw Exception('Gemini did not return any valid quiz questions.');
    }

    final flashcards = (json['flashcards'] as List? ?? const [])
        .map((f) => FlashcardModel(
              front: (f['front'] ?? '') as String,
              back: (f['back'] ?? '') as String,
            ))
        .toList();

    return (quiz: QuizModel(questions: questions), flashcards: flashcards);
  }

  Future<List<FlashcardModel>> generateFlashcards(PlatformFile file) async {
    final model = _build(
      Schema.object(
        properties: {
          'flashcards': Schema.array(
            items: Schema.object(
              properties: {
                'front': Schema.string(),
                'back': Schema.string(),
              },
            ),
          ),
        },
      ),
      modelName: _fastModelName,
    );

    const prompt =
        'Create 8 useful study flashcards from this lecture note. Return JSON '
        'with a "flashcards" array; each card must have a short "front" '
        'question or term and a clear "back" answer. Use only the document.';

    final json = await _run(model, _content(file, prompt), 'flashcards');
    final flashcards = (json['flashcards'] as List? ?? const [])
        .map(
          (card) => FlashcardModel(
            front: (card['front'] ?? '') as String,
            back: (card['back'] ?? '') as String,
          ),
        )
        .where((card) => card.front.trim().isNotEmpty && card.back.trim().isNotEmpty)
        .toList();

    if (flashcards.isEmpty) {
      throw Exception('Gemini did not return any valid flashcards.');
    }
    return flashcards;
  }
}
