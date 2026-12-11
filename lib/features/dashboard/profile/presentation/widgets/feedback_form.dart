import 'package:flutter/material.dart';
import 'package:studymate_ai/features/general_widgets/app_textfield.dart';

class FeedbackForm extends StatelessWidget {
  const FeedbackForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppFormField(
          label: "Talk to us",
          hintText: "Tell us what you think about StudyMate AI...",
          maxLines: 5,
        ),
      ],
    );
  }
}