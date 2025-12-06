import 'package:flutter/material.dart';

class AlertHelper {
  static Future<void> showDynamicPopupDialog({
    required BuildContext context,
    required Widget child,
    double borderRadius = 20.0,
    required Color bgColor,
    double? height,
    double? width,
    double? verticalPadding,
    Color? barrierColor,
    bool barrierDismissible = true,
  }) {
    return showDialog(
      context: context,
      barrierColor: barrierColor,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext dialogContext) {
        final mediaQuery = MediaQuery.of(context);
        final dialogHeight = height ?? mediaQuery.size.height * 0.6;
        final dialogWidth = width ?? mediaQuery.size.width * 0.85;
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(
            vertical: 24,
            horizontal: 20,
          ),
          child: Container(
            height: dialogHeight,
            width: dialogWidth,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            padding: EdgeInsets.symmetric(
              vertical: verticalPadding ?? 40,
              horizontal: 20,
            ),
            child: child,
          ),
        );
      },
    );
  }
}
