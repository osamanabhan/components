/// Spacing, radii, and layout tokens used by UI components.
abstract final class AppSizes {
  AppSizes._();

  // Bottom navigation bar
  static const double bottomNavHorizontalPadding = 18;
  static const double bottomNavBottomPadding = 14;
  static const double bottomNavBarRadius = 28;
  static const double bottomNavBarHeight = 64;
  static const double bottomNavShadowBlur = 18;
  static const double bottomNavShadowOffsetY = 10;
  static const double bottomNavIconSize = 24;
  static const double bottomNavHitUnselected = 40;
  static const double bottomNavHitSelected = 46;
  static const double bottomNavInkRadius = 28;
  static const Duration bottomNavSelectionDuration = Duration(milliseconds: 180);

  // Home
  static const double homeHorizontalPadding = 24;
  static const double homeVerticalGap = 16;
  static const double homeHeadlineToSubtitleGap = 8;
  static const double homeHeroIconSize = 56;
  static const double homeSubtitleLineHeight = 1.45;

  // Shared SVG UI
  static const double ssssUiWidth = 326;
  static const double ssssUiHeight = 552;

  // Shared coded UI (layout translated from ssss.svg)
  static const double ssssPagePadding = 8;
  static const double ssssCardRadius = 8;
  static const double ssssCardHeight = 113;
  static const double ssssCardGap = 8;
  static const double ssssCardInnerPadding = 16;
  static const double ssssStatusIconSize = 18;
  static const double ssssHeaderHeight = 56;
}
