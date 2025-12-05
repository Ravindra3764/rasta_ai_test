import 'package:flutter/material.dart';
import 'package:rasta_ai/helpers/AssetsHelper.dart';
import 'package:rasta_ai/style/app_theme.dart';

class GoldenTextButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double buttonWidth;
  final double borderWidth;
  final double buttonHeight;
  final double btnBorderRadius;
  final double iconSize;
  final TextStyle? buttonTextStyle;
  final Color btnBackgroundColor;
  final Color borderColor;
  final List<BoxShadow>? boxShadow;
  final bool isLoading;
  final bool isEnabled;
  final bool isShowIcon;
  final bool isShowGradient;
  final String? iconAssetName;

  const GoldenTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.buttonWidth,
    this.buttonTextStyle,
    this.buttonHeight = 44.0,
    this.btnBorderRadius = 200.0,
    this.borderWidth = 0,
    this.btnBackgroundColor = AppTheme.textPrimary,
    this.borderColor = Colors.transparent,
    this.boxShadow,
    this.isShowGradient = true,
    this.iconSize = 20,
    this.isLoading = false,
    this.isEnabled = true,
    this.isShowIcon = false, // default false
    this.iconAssetName,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isEnabled ? 1.0 : 0.6,
      child: GestureDetector(
        onTap: isLoading || !isEnabled ? null : onPressed,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: btnBackgroundColor,
            gradient: isShowGradient ? AppTheme.gradientButton : null,
            borderRadius: BorderRadius.circular(btnBorderRadius),
            border: Border.all(color: borderColor, width: borderWidth),
            boxShadow: boxShadow,
          ),
          width: buttonWidth,
          height: buttonHeight,
          child: isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: AppTheme.background,
                    strokeWidth: 3,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (isShowIcon && iconAssetName != null) ...[
                      AssetsHelper.getSVGIcon(
                        iconAssetName!,
                        width: iconSize,
                        height: iconSize,
                      ),
                      const SizedBox(width: 08),
                    ],
                    Text(
                      text,
                      textAlign: TextAlign.center,

                      style:
                          buttonTextStyle ??
                          TextStyle(
                            color: AppTheme.background,
                            fontSize: 16,
                            height: 24 / 16,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
