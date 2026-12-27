import 'package:flutter/widgets.dart';

import 'responsive_breakpoints.dart';

/// Extension replacing manual width checks throughout both apps.
extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  PlatformTier get platformTier {
    final width = screenWidth;
    if (width < ResponsiveBreakpoints.mobileMax) return PlatformTier.mobile;
    if (width < ResponsiveBreakpoints.smallTabletMax) {
      return PlatformTier.smallTablet;
    }
    return PlatformTier.largeTablet;
  }

  bool get isMobile => platformTier == PlatformTier.mobile;
  bool get isSmallTablet => platformTier == PlatformTier.smallTablet;
  bool get isMobileOrSmallTablet =>
      screenWidth < ResponsiveBreakpoints.smallTabletMax;
  bool get isLargeTabletOrDesktop =>
      screenWidth >= ResponsiveBreakpoints.smallTabletMax;

  T responsive<T>({
    T? mobile,
    T? smallTablet,
    T? largeTablet,
    required T defaultValue,
  }) {
    return switch (platformTier) {
      PlatformTier.mobile => mobile ?? defaultValue,
      PlatformTier.smallTablet => smallTablet ?? mobile ?? defaultValue,
      PlatformTier.largeTablet => largeTablet ?? defaultValue,
    };
  }
}

