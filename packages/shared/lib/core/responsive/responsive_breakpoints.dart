/// Exact 3 adaptive tiers for Mobile, Small Tablet, and Large Tablet.
/// Desktop breakpoints are intentionally omitted.
abstract final class ResponsiveBreakpoints {
  static const double mobileMax = 600;
  static const double smallTabletMax = 1200;
  static const double largeTabletMax = 1400;
  static const double formMaxWidth = 850;
}

enum PlatformTier {
  mobile,
  smallTablet,
  largeTablet,
}

