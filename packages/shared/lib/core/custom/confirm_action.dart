import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../theme/dimensions.dart';

/// Non-dialog confirmation sheet used before destructive staff actions.
Future<bool> confirmAction(
  BuildContext context, {
  required String titleKey,
  String? messageKey,
  String confirmKey = 'common_confirm',
}) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(Dimensions.radiusLG),
      ),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(Dimensions.paddingLG),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              titleKey.tr(),
              style: Theme.of(sheetContext).textTheme.titleMedium,
            ),
            if (messageKey != null) ...[
              const SizedBox(height: Dimensions.paddingSM),
              Text(messageKey.tr()),
            ],
            const SizedBox(height: Dimensions.paddingLG),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(sheetContext).pop(false),
                    child: Text('common_cancel'.tr()),
                  ),
                ),
                const SizedBox(width: Dimensions.paddingMD),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.of(sheetContext).pop(true),
                    child: Text(confirmKey.tr()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  return result ?? false;
}
