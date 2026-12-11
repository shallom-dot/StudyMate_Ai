import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/note_analysis_model.dart';

final noteAnalysisProvider = StateProvider<NoteAnalysisModel?>((ref) => null);

final studyMaterialsLoadingProvider = StateProvider<bool>((ref) => false);

final studyMaterialsErrorProvider = StateProvider<String?>((ref) => null);
