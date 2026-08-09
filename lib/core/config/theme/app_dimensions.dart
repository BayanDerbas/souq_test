import 'package:flutter/widgets.dart';

class AppDimensions {
  AppDimensions._();

  // ── Breakpoints ────────────────────────────────────────────────────────────
  static const double _mobileBreakpoint = 600.0;
  static const double _tabletBreakpoint = 900.0;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).shortestSide < _mobileBreakpoint;

  static bool isTablet(BuildContext context) {
    final s = MediaQuery.sizeOf(context).shortestSide;
    return s >= _mobileBreakpoint && s < _tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).shortestSide >= _tabletBreakpoint;

  // ── Adaptive helper ────────────────────────────────────────────────────────
  static T adaptive<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context)) return desktop ?? tablet ?? mobile;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }

  // ── Spacing ────────────────────────────────────────────────────────────────
  static const double spaceXS = 4;
  static const double spaceS = 8;
  static const double spaceM = 12;
  static const double spaceL = 16;
  static const double spaceXL = 24;
  static const double spaceXXL = 32;
  static const double spaceXXXL = 48;

  // ── Radius ─────────────────────────────────────────────────────────────────
  static const double radiusXS = 4;
  static const double radiusS = 8;
  static const double radiusM = 14;
  static const double radiusL = 24;
  static const double radiusXL = 32;

  // ── Component sizes ────────────────────────────────────────────────────────
  static const double buttonHeight = 54;
  static const double inputHeight = 54;
  static const double iconSize = 15;
  static const double iconSizeXS = 18;
  static const double iconSizeS = 20;
  static const double iconSizeM = 22;
  static const double iconSizeL = 25;
  static const double iconSizeXL = 30;
  static const double iconSizeXXL = 35;

  // ── Font sizes ─────────────────────────────────────────────────────────────
  static const double fontXS = 10;
  static const double fontS = 12;
  static const double fontSM = 13;
  static const double fontM = 14;
  static const double fontMS = 15;
  static const double fontL = 16;
  static const double fontXL = 18;
  static const double fontXXL = 22;

  // ── Adaptive layout ────────────────────────────────────────────────────────
  static double horizontalPadding(BuildContext context) =>
      adaptive(context, mobile: 24, tablet: 48, desktop: 96);

  static double maxContentWidth(BuildContext context) =>
      adaptive(context, mobile: double.infinity, tablet: 560, desktop: 480);

  static double logoSize(BuildContext context) =>
      adaptive(context, mobile: 90, tablet: 105, desktop: 115);

  static double headerFontSize(BuildContext context) =>
      adaptive(context, mobile: 28, tablet: 32, desktop: 36);

  static double titleFontSize(BuildContext context) =>
      adaptive(context, mobile: 24, tablet: 28, desktop: 30);

  static double labelFontSize(BuildContext context) =>
      adaptive(context, mobile: 16, tablet: 17, desktop: 18);

  // static int productCardGridCount(BuildContext context) {
  //   final width = MediaQuery.sizeOf(context).width;
  //   const referenceCardWidth = 170.0;

  //   final count = (width / referenceCardWidth).floor();
  //   return count.clamp(2, 6);
  // }
  static int productCardGridCount(BuildContext context) {
    final orientation = MediaQuery.orientationOf(context);
    final isLandscape = orientation == Orientation.landscape;

    if (isDesktop(context)) return 5;
    if (isTablet(context)) return isLandscape ? 5 : 4;
    return isLandscape ? 4 : 2;
  }

  static double profileAvatarSize(BuildContext context) =>
    adaptive(context, mobile: 64, tablet: 72, desktop: 80);
    

  static double cartItemImageSize(BuildContext context) =>
      adaptive(context, mobile: 64, tablet: 76, desktop: 84);

  static double cartTabIconSize(BuildContext context) =>
      adaptive(context, mobile: 18, tablet: 20, desktop: 22);

  static double summaryFontSize(BuildContext context) =>
      adaptive(context, mobile: 20, tablet: 22, desktop: 24);

  static double attachIconContainerSize(BuildContext context) =>
      adaptive(context, mobile: 56, tablet: 64, desktop: 72);

  static double attachIconSize(BuildContext context) =>
      adaptive(context, mobile: 28, tablet: 32, desktop: 36);

  static double attachLabelFontSize(BuildContext context) =>
      adaptive(context, mobile: 12, tablet: 13, desktop: 14);
}
