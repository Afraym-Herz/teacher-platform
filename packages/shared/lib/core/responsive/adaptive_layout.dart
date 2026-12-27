import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'responsive_breakpoints.dart';
import 'responsive_extensions.dart';

/// Three-tier adaptive layout shell (Mobile, Small Tablet, Large Tablet).
/// No desktop layout is supported.
class AdaptiveLayout extends StatelessWidget {
  const AdaptiveLayout({
    super.key,
    required this.mobileLayout,
    this.smallTabletLayout,
    this.largeTabletLayout,
  });

  final WidgetBuilder mobileLayout;
  final WidgetBuilder? smallTabletLayout;
  final WidgetBuilder? largeTabletLayout;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final designSize = width >= ResponsiveBreakpoints.mobileMax
            ? Size(width, 844)
            : const Size(390, 844);
        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, _) {
            return switch (context.platformTier) {
              PlatformTier.mobile => mobileLayout(context),
              PlatformTier.smallTablet =>
                (smallTabletLayout ?? mobileLayout)(context),
              PlatformTier.largeTablet =>
                (largeTabletLayout ?? smallTabletLayout ?? mobileLayout)(
                  context,
                ),
            };
          },
        );
      },
    );
  }
}

