import 'package:file_picker/file_picker.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/sumarry_model.dart';

class ChatScreenArgs {
  final PlatformFile file;
  final SummaryModel? summary;

  const ChatScreenArgs({
    required this.file,
    this.summary,
  });
}

//final NoteAnalysisModel note;
