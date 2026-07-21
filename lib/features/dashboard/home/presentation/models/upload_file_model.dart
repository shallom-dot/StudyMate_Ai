import 'package:file_picker/file_picker.dart';

class UploadFileModel {
  const UploadFileModel({
    required this.file,
  });

  final PlatformFile file;

  String get name => file.name;

  int get size => file.size;

  String get extension => file.extension?.toLowerCase() ?? '';
}