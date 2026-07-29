class SummaryModel {
  final String summary;
  final List<String> keyPoints;
  final List<DefinitionModel> definitions;

  const SummaryModel({
    required this.summary,
    required this.keyPoints,
    required this.definitions,
  });
}

class DefinitionModel {
  final String title;
  final String description;

  const DefinitionModel({
    required this.title,
    required this.description,
  });
}