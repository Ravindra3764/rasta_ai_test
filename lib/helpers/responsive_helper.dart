import 'dart:math';
import 'package:flutter/material.dart';

enum DeviceTypeResponsive {
  smallPhone,
  mediumPhone,
  largePhone,
  phablet,
  smallTablet,
  mediumTablet,
  largeTablet,
  desktop,
}

class ResponsiveHelper {
  static DeviceTypeResponsive getDeviceType(BuildContext context) {
    final width = MediaQuery.of(context).size.shortestSide;

    if (width >= 1280) return DeviceTypeResponsive.desktop;
    if (width >= 960) return DeviceTypeResponsive.largeTablet;
    if (width >= 720) return DeviceTypeResponsive.mediumTablet;
    if (width >= 600) return DeviceTypeResponsive.smallTablet;
    if (width >= 480) return DeviceTypeResponsive.phablet;
    if (width >= 390) return DeviceTypeResponsive.largePhone;
    if (width >= 360) return DeviceTypeResponsive.mediumPhone;
    return DeviceTypeResponsive.smallPhone;
  }

  static double getResponsiveWidth(BuildContext context, double designWidth) {
    final screenWidth = MediaQuery.of(context).size.width;
    final deviceType = getDeviceType(context);

    // AppGlobal.printLog("screenWidth => $screenWidth");
    switch (deviceType) {
      case DeviceTypeResponsive.smallPhone:
        return screenWidth * (designWidth / 320.0);
      case DeviceTypeResponsive.mediumPhone:
        return screenWidth * (designWidth / 360.0);
      case DeviceTypeResponsive.largePhone:
        return screenWidth * (designWidth / 430.0);
      case DeviceTypeResponsive.phablet:
        return screenWidth * (designWidth / 480.0);
      case DeviceTypeResponsive.smallTablet:
        return screenWidth * (designWidth / 600.0);
      case DeviceTypeResponsive.mediumTablet:
        return screenWidth * (designWidth / 768.0);
      case DeviceTypeResponsive.largeTablet:
        return screenWidth * (designWidth / 1024.0);
      case DeviceTypeResponsive.desktop:
        return screenWidth * (designWidth / 1440.0);
    }
  }

  static double getResponsiveHeight(BuildContext context, double designHeight) {
    double screenHeight = MediaQuery.of(context).size.height;
    DeviceTypeResponsive type = getDeviceType(context);

    // AppGlobal.printLog("screenHeight => $screenHeight");
    switch (type) {
      case DeviceTypeResponsive.smallPhone:
        return screenHeight * (designHeight / 568.0);
      case DeviceTypeResponsive.mediumPhone:
        return screenHeight * (designHeight / 667.0);
      case DeviceTypeResponsive.largePhone:
        return screenHeight * (designHeight / 932.0);
      case DeviceTypeResponsive.phablet:
        return screenHeight * (designHeight / 960.0);
      case DeviceTypeResponsive.smallTablet:
        return screenHeight * (designHeight / 1024.0);
      case DeviceTypeResponsive.mediumTablet:
        return screenHeight * (designHeight / 1200.0);
      case DeviceTypeResponsive.largeTablet:
        return screenHeight * (designHeight / 1366.0);
      case DeviceTypeResponsive.desktop:
        return screenHeight * (designHeight / 900.0);
    }
  }

  static double getDynamicSpacerHeightWithAppBar({
    required BuildContext context,
    required double totalTargetHeight,
  }) {
    const appBarHeight = kToolbarHeight;
    final statusBarHeight = MediaQuery.of(context).padding.top;

    final occupiedHeight = statusBarHeight + appBarHeight;
    final remainingSpacerHeight = totalTargetHeight - occupiedHeight;

    return remainingSpacerHeight > 0 ? remainingSpacerHeight : 0;
  }

  static double getBottomSafePadding({required BuildContext context}) {
    final double bottomSystemPadding = MediaQuery.of(
      context,
    ).viewPadding.bottom;
    final bool isIOS = Theme.of(context).platform == TargetPlatform.iOS;

    if (isIOS) {
      return bottomSystemPadding;
    }
    if (bottomSystemPadding == 0.0) {
      return (bottomSystemPadding + 34.0);
    } else if (bottomSystemPadding == 24.0) {
      return (bottomSystemPadding + 10.0);
    } else if (bottomSystemPadding == 32.0) {
      return (bottomSystemPadding + 2);
    } else if (bottomSystemPadding >= 48.0) {
      return bottomSystemPadding + 34;
    } else {
      return max(bottomSystemPadding, 34.0);
    }
  }

  static bool isBottomHide({required BuildContext context}) {
    return MediaQuery.of(context).viewInsets.bottom == 0;
  }

  static double getTopSafePadding({required BuildContext context}) {
    final double topSystemPadding = MediaQuery.of(context).viewPadding.top;
    final bool isIOS = Theme.of(context).platform == TargetPlatform.iOS;

    if (isIOS) {
      return topSystemPadding;
    }
    if (topSystemPadding == 0.0) {
      return (topSystemPadding + 34.0);
    } else if (topSystemPadding == 24.0) {
      return (topSystemPadding + 10.0);
    } else if (topSystemPadding == 32.0) {
      return (topSystemPadding + 2);
    } else if (topSystemPadding >= 48.0) {
      return topSystemPadding + 34;
    } else {
      return max(topSystemPadding, 34.0);
    }
  }

  static double getCustomAppBarHeight(BuildContext context) {
    final double topSafePadding = MediaQuery.of(context).viewPadding.top;
    const double baseAppBarHeight = kToolbarHeight;
    const double extraPadding = 0.0;

    return topSafePadding + baseAppBarHeight + extraPadding;
  }
}
