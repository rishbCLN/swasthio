/// Swasthio Spacing Tokens — 4dp base grid
abstract final class SwasthioSpacing {
  SwasthioSpacing._();

  static const double s1 = 4;
  static const double s2 = 8;
  static const double s3 = 12;
  static const double s4 = 16;
  static const double s5 = 20;
  static const double s6 = 24;
  static const double s8 = 32;
  static const double s10 = 40;
  static const double s12 = 48;
  static const double s16 = 64;

  /// Screen horizontal padding
  static const double screenH = s6;

  /// Screen vertical padding (top/bottom)
  static const double screenV = s12;

  /// Standard card internal padding
  static const double cardPadding = s4;

  /// List item vertical padding
  static const double listItemV = s3;

  /// Section gap between major content blocks
  static const double sectionGap = s8;
}

/// Swasthio Corner Radius Tokens
abstract final class SwasthioRadius {
  SwasthioRadius._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double full = 9999;
}
