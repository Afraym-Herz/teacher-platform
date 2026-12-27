import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../theme/dimensions.dart';

/// Fallback screen for unknown routes.
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('common_not_found')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.paddingLG),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: Dimensions.iconLG),
              const SizedBox(height: Dimensions.paddingMD),
              Text(
                'common_not_found'.tr(),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
