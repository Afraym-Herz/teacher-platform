import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

/// Shows a localized failure in a snack bar (no raw exceptions to UI).
void showFailure(BuildContext context, Object? error) {
  AppSnackBar.error(context, failureText(error));
}

/// Shows a localized success message in a snack bar.
void showSuccess(BuildContext context, String message) {
  AppSnackBar.success(context, message);
}
