import 'package:flutter/material.dart';
import 'package:rasta_ai/common/gradient_button.dart';
import 'package:rasta_ai/helpers/AssetsHelper.dart';
import 'package:rasta_ai/helpers/hive_helper.dart';
import 'package:rasta_ai/helpers/navigate_helper.dart';
import 'package:rasta_ai/style/app_theme.dart';

class CourseDetailsViewmodel extends ChangeNotifier {
  late BuildContext context;

  init({required BuildContext context}) {
    this.context = context;
    notifyListeners();
  }

  void getCourse(dynamic id) {
    HiveCourseHelper.getCourseById(id);
    notifyListeners();
  }

  Future<void> openDeleteDialog(
    BuildContext context, {
    required String title,
    required String description,
    required String iconName,
    required String buttonText,
    required VoidCallback onPressed,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        final size = MediaQuery.of(dialogContext).size;

        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 20,
          ),
          child: Container(
            width: size.width,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.white.withOpacity(0.1),
                  child: AssetsHelper.getSVGIcon(
                    iconName,
                    width: 40,
                    height: 40,
                  ),
                ),

                const SizedBox(height: 20),

                // Title
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 10),

                // Description
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 15, color: Colors.black54),
                ),

                const SizedBox(height: 24),

                // Buttons Row
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppTheme.textPrimary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(60),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: AppTheme.textPrimary),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GoldenTextButton(
                        text: buttonText,
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          onPressed();
                        },
                        buttonWidth: size.width,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
