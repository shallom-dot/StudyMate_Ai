class ProcessingStepModel {
  const ProcessingStepModel({
    required this.title,
    required this.description,
    this.completed = false,
    this.active = false,
  });

  final String title;
  final String description;
  final bool completed;
  final bool active;

  ProcessingStepModel copyWith({
    String? title,
    String? description,
    bool? completed,
    bool? active,
  }) {
    return ProcessingStepModel(
      title: title ?? this.title,
      description: description ?? this.description,
      completed: completed ?? this.completed,
      active: active ?? this.active,
    );
  }
}