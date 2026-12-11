import 'package:file_picker/file_picker.dart';

class RecentNoteModel {
  const RecentNoteModel({
    required this.file,
    required this.uploadedAt,
  });

  final PlatformFile file;
  final DateTime uploadedAt;

  String get title => file.name;
  String get extension => (file.extension ?? '').toLowerCase();
}
