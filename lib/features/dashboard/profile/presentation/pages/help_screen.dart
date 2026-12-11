import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/contact_support_form.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/expandable_support_tile.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/feedback_form.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/report_bugs.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/settings_card.dart';
import 'package:studymate_ai/features/dashboard/profile/presentation/widgets/settings_section_tile.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  int? _expandedIndex;

  void _toggle(int index) {
    setState(() {
      _expandedIndex = _expandedIndex == index ? null : index;
    });
  }

  String get _buttonText {
    switch (_expandedIndex) {
      case 0:
        return "Send Message";
      case 1:
        return "Submit Report";
      case 2:
        return "Send Feedback";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            const SectionTitle(title: "Help & Support"),

            Text(
              "Need assistance? We're here to help whenever you need us.",
              style: context.textTheme.s14w400.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),

            24.verticalSpace,

            SettingsCard(
              children: [
                ExpandableSupportTile(
                  title: "Contact Support",
                  expanded: _expandedIndex == 0,
                  onTap: () => _toggle(0),
                  child: const ContactSupportForm(),
                ),

                ExpandableSupportTile(
                  title: "Report a Bug",
                  expanded: _expandedIndex == 1,
                  onTap: () => _toggle(1),
                  child: const ReportBugForm(),
                ),

                ExpandableSupportTile(
                  title: "Send Feedback",
                  expanded: _expandedIndex == 2,
                  onTap: () => _toggle(2),
                  child: const FeedbackForm(),
                ),
              ],
            ),

            if (_expandedIndex != null) ...[
              24.verticalSpace,

              AppButton(
                text: _buttonText,
                onPressed: () {
                  switch (_expandedIndex) {
                    case 0:
                      // Send support message
                      break;

                    case 1:
                      // Submit bug report
                      break;

                    case 2:
                      // Submit feedback
                      break;
                  }
                },
              ),
            ],
            40.verticalSpace,
            Center(
              child: Text(
                "We'll get back to you as soon as possible.",
                textAlign: TextAlign.center,
                style: context.textTheme.s13w400.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
