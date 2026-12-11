import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/features/general_widgets/app_textfield.dart';

class ReportBugForm extends StatelessWidget {
  const ReportBugForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppFormField(
          label: "Issue Title",
          hintText: "Briefly describe the issue",
        ),

        8.verticalSpace,

        AppFormField(
          label: "What happened?",
          hintText: "Describe the issue in as much detail as possible...",
          maxLines: 5,
        ),
      ],
    );
  }
}
