import 'package:studymate_ai/gen/assets.gen.dart';

extension FileIconExtension on String {
  String get fileIcon {
    switch (toLowerCase()) {
      case 'pdf':
        return Assets.images.acrobat.path;

      case 'doc':
      case 'docx':
        return Assets.images.doc.path;

      case 'ppt':
      case 'pptx':
        return Assets.images.powerPoint.path;

      case 'txt':
        return Assets.images.text.path;

      case 'md':
        return Assets.images.markdownIcon.path;

      default:
        return Assets.images.book.path;
    }
  }
}