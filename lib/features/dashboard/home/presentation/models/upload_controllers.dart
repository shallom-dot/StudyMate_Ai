import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:studymate_ai/config/utils/enums.dart';
import 'package:studymate_ai/config/utils/validators.dart';
import 'package:studymate_ai/features/dashboard/home/data/upload_service.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/models/upload_status_model.dart';


final uploadProvider =
NotifierProvider<UploadNotifier, UploadStatus>(
  UploadNotifier.new,
);

class UploadNotifier extends Notifier<UploadStatus> {
  late final UploadService _service;

  @override
  UploadStatus build() {
    _service = UploadService();
    return const UploadStatus();
  }

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      withData: true,
      type: FileType.custom,
      allowedExtensions: UploadValidator.supportedExtensions,
    );

    if (result == null) return;

    final file = result.files.first;

    if (!UploadValidator.isSupported(file)) {
      state = state.copyWith(
        errorMessage: "Unsupported file type.",
      );
      return;
    }

    if (!UploadValidator.isValidSize(file)) {
      state = state.copyWith(
        errorMessage: "Maximum file size is 50MB.",
      );
      return;
    }

    state = state.copyWith(
      state: UploadState.selected,
      file: file,
      progress: 0,
      clearError: true,
    );
  }

  Future<void> upload() async {
    if (state.file == null) return;

    state = state.copyWith(
      state: UploadState.uploading,
      progress: 0,
      clearError: true,
    );

    await for (final progress in _service.upload()) {
      state = state.copyWith(
        progress: progress,
      );
    }

    state = state.copyWith(
      state: UploadState.completed,
      progress: 1,
    );
  }

  void removeFile() {
    state = const UploadStatus();
  }

  void clearError() {
    state = state.copyWith(
      clearError: true,
    );
  }

  void reset() {
    state = const UploadStatus();
  }
}