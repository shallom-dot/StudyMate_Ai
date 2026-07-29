import 'package:file_picker/file_picker.dart';
import 'package:studymate_ai/features/dashboard/ai/presentations/models/sumarry_model.dart';

class SummaryScreenArgs {
  final PlatformFile file;
  final SummaryModel summary;

  const SummaryScreenArgs({
    required this.file,
    required this.summary,
  });
}