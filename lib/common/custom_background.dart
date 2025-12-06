import 'package:flutter/material.dart';
import 'package:rasta_ai/helpers/AssetsHelper.dart';
import 'package:rasta_ai/helpers/navigate_helper.dart';
import 'package:rasta_ai/helpers/responsive_helper.dart';
import 'package:rasta_ai/style/app_theme.dart';

class CustomBackground extends StatelessWidget {
  final Widget child;
  final bool isTopPadding,
      isBackButtonShow,
      isBottomPadding,
      isBgColor,
      isShowTrailingSvgIcon,
      isShowBackIcon;

  final Color? backgroundColor;
  final double leftAndRightPadding,
      appBarTopPadding,
      backButtonLeftPadding,
      txtFontSize,
      screenTopPadding;
  final VoidCallback? onPressed;
  final String? iconBackTitle;
  final String? trailingSvgIcon;
  final VoidCallback? onTrailingButtonPressed;
  final double? trailingIconSize;
  final Color? trailingIconColor;
  final Widget? trallingwidget;

  const CustomBackground({
    super.key,
    required this.child,
    this.backButtonLeftPadding = 14.0,
    this.leftAndRightPadding = 14.0,
    this.screenTopPadding = 16.0,
    this.trailingIconSize = 20.0,
    this.txtFontSize = 20.0,
    this.appBarTopPadding = 0.0,
    this.isShowTrailingSvgIcon = false,
    this.isBackButtonShow = true,
    this.isBottomPadding = true,
    this.isTopPadding = false,
    this.isBgColor = false,
    this.onPressed,
    this.trallingwidget,
    this.onTrailingButtonPressed,
    this.trailingSvgIcon,
    this.backgroundColor,
    this.trailingIconColor,
    this.iconBackTitle,
    this.isShowBackIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    final double topBar = MediaQuery.of(context).padding.top + 12.0;
    var bottomSafeNotch = ResponsiveHelper.getBottomSafePadding(
      context: context,
    );
    var screenSize = MediaQuery.of(context).size;
    return Container(
      width: screenSize.width,
      height: screenSize.height,
      decoration: BoxDecoration(
        gradient: AppTheme.gradientButton,
        color: isBgColor ? backgroundColor : AppTheme.background,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: backButtonLeftPadding,
              top: isTopPadding ? appBarTopPadding : topBar,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Visibility(
                    visible: isBackButtonShow,
                    child: CustomBackButton(
                      // isShowTrailingSvgIcon: isShowTrailingSvgIcon,
                      textFontSize: txtFontSize,
                      iconTitle: iconBackTitle,
                      isShowBackIcon: isShowBackIcon,
                      onPressed: onPressed ?? () => NavigatorHelper().pop(),
                    ),
                  ),
                ),
                Visibility(
                  visible: isShowTrailingSvgIcon,
                  child: GestureDetector(
                    onTap: onTrailingButtonPressed,
                    child: Padding(
                      padding: EdgeInsets.only(right: 14),
                      child:
                          trallingwidget ??
                          AssetsHelper.getSVGIcon(
                            trailingSvgIcon ?? "ic_clap.svg",
                            width: trailingIconSize,
                            height: trailingIconSize,
                            color: trailingIconColor ?? AppTheme.textPrimary,
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                leftAndRightPadding,
                screenTopPadding,
                leftAndRightPadding,
                isBottomPadding ? bottomSafeNotch : 0,
              ),
              child: Container(color: AppTheme.background, child: child),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomBackButton extends StatelessWidget {
  final String iconName;

  final String? iconTitle;
  final VoidCallback? onPressed;
  final double iconSize, textFontSize;
  final bool isShowBackIcon;

  const CustomBackButton({
    super.key,
    this.iconName = "ic_back_button.svg",
    this.iconTitle,
    this.onPressed,
    this.iconSize = 24.0,
    this.textFontSize = 20.0,
    this.isShowBackIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    final double backButtonWidth = isShowBackIcon ? (iconSize + 4) : 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (isShowBackIcon) ...[
          InkWell(
            splashColor: Colors.transparent,
            onTap: onPressed ?? () => NavigatorHelper().pop(),
            child: Padding(
              padding: EdgeInsets.only(right: 04, top: 04, bottom: 04),
              child: AssetsHelper.getSVGIcon(
                iconName,
                width: iconSize,
                height: iconSize,
                color: AppTheme.background,
              ),
            ),
          ),
        ],

        Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: backButtonWidth),
            child: Visibility(
              visible: iconTitle != null,
              child: Text(
                iconTitle ?? '',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.background,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                // style: Fonts.semiBoldTextStyle(fontSize: textFontSize, color: AppTheme.getTextLargeColor(context)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
