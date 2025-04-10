import 'package:flutter/material.dart';

class ResponsiveUtils {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1200;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  static double getScreenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double getScreenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static double getAdaptiveFontSize(BuildContext context, double baseSize) {
    if (isMobile(context)) {
      return baseSize;
    } else if (isTablet(context)) {
      return baseSize * 1.2;
    } else {
      return baseSize * 1.4;
    }
  }

  static double getAdaptivePadding(BuildContext context, double basePadding) {
    if (isMobile(context)) {
      return basePadding;
    } else if (isTablet(context)) {
      return basePadding * 1.2;
    } else {
      return basePadding * 1.4;
    }
  }

  static double getAdaptiveIconSize(BuildContext context, double baseSize) {
    if (isMobile(context)) {
      return baseSize;
    } else if (isTablet(context)) {
      return baseSize * 1.2;
    } else {
      return baseSize * 1.4;
    }
  }

  static EdgeInsets getAdaptivePaddingAll(
      BuildContext context, double basePadding) {
    double padding = getAdaptivePadding(context, basePadding);
    return EdgeInsets.all(padding);
  }

  static EdgeInsets getAdaptivePaddingSymmetric(
      BuildContext context, double horizontal, double vertical) {
    double hPadding = getAdaptivePadding(context, horizontal);
    double vPadding = getAdaptivePadding(context, vertical);
    return EdgeInsets.symmetric(horizontal: hPadding, vertical: vPadding);
  }
}
