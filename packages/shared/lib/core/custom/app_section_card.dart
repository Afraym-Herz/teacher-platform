import 'package:flutter/material.dart';

import '../theme/dimensions.dart';

/// Card container with optional title and consistent padding.
class AppSectionCard extends StatelessWidget {
  const AppSectionCard({
    super.key,
    required this.child,
    this.title,
    this.padding = const EdgeInsets.all(Dimensions.paddingMD),
  });

  final Widget child;
  final String? title;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: Dimensions.paddingMD),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimensions.radiusLG),
        side: BorderSide(color: Theme.of(context).dividerColor),
      ),
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (title != null) ...[
              Text(
                title!,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: Dimensions.paddingSM),
            ],
            child,
          ],
        ),
      ),
    );
  }
}
