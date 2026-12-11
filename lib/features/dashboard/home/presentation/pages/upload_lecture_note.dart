import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/config/utils/enums.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/models/upload_controllers.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/widgets/upload_completed.dart';
import 'package:studymate_ai/features/dashboard/home/presentation/widgets/upload_feature_section.dart';
import 'package:studymate_ai/features/general_widgets/app_bar.dart';

import '../widgets/upload_drop_zone.dart';

class UploadLectureNote extends ConsumerWidget {
  const UploadLectureNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(uploadProvider);

    ref.listen(uploadProvider, (previous, next) {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));

        ref.read(uploadProvider.notifier).clearError();
      }
    });

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: const AppCustomAppBar(title: "Upload Lecture Note"),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UploadDropZone(
                  status: status,
                  onBrowse: () {
                    ref.read(uploadProvider.notifier).pickFile();
                  },
                  onRemove: () {
                    ref.read(uploadProvider.notifier).removeFile();
                  },
                  onContinue: () {
                    ref.read(uploadProvider.notifier).upload();
                  },
                ),

                if (status.state != UploadState.completed)
                  const UploadFeaturesSection(),

                if (status.state == UploadState.completed) ...[
                  UploadCompletedCard(
                    file: status.file!,
                    onGenerateSummary: () {
                      // Navigate to summary
                    },
                    onUploadAnother: () {
                      ref.read(uploadProvider.notifier).reset();
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
