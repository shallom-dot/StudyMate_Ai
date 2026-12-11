import 'package:file_picker/file_picker.dart';

class UploadValidator {
  UploadValidator._();

  static const supportedExtensions = [
    'pdf',
    'docx',
    'pptx',
    'txt',
    'md',
  ];

  static bool isSupported(PlatformFile file) {
    final extension = file.extension?.toLowerCase();

    return extension != null &&
        supportedExtensions.contains(extension);
  }

  static bool isValidSize(
    PlatformFile file, {
    int maxMb = 14,
  }) {
    return file.size <= maxMb * 1024 * 1024;
  }
}
