import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/features/general_widgets/app_textfield.dart';

class ContactSupportForm extends StatelessWidget {
  const ContactSupportForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppFormField(label: "Email", hintText: "Enter your email"),

        8.verticalSpace,

        AppFormField(label: "Subject", hintText: "What's this about?"),

        8.verticalSpace,

        AppFormField(
          label: "Message",
          hintText: "Tell us how we can help...",
          maxLines: 5,
        ),
      ],
    );
  }
}
