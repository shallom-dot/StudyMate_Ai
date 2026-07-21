import 'package:file_picker/file_picker.dart';
import 'package:studymate_ai/config/utils/enums.dart';

class UploadStatus {
  const UploadStatus({
    this.state = UploadState.idle,
    this.file,
    this.progress = 0,
    this.errorMessage,
  });

  final UploadState state;
  final PlatformFile? file;
  final double progress;
  final String? errorMessage;

  UploadStatus copyWith({
    UploadState? state,
    PlatformFile? file,
    double? progress,
    String? errorMessage,
    bool clearFile = false,
    bool clearError = false,
  }) {
    return UploadStatus(
      state: state ?? this.state,
      file: clearFile ? null : (file ?? this.file),
      progress: progress ?? this.progress,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
