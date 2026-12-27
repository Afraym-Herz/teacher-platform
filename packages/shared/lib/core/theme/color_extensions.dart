import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Brightness-aware color extensions on [BuildContext].
extension AppColorExtensions on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  Color get appPrimary =>
      isDarkMode ? AppColors.primaryLight : AppColors.primary;
  Color get appBackground =>
      isDarkMode ? AppColors.backgroundDark : AppColors.backgroundLight;
  Color get appSurface =>
      isDarkMode ? AppColors.surfaceDark : AppColors.surfaceLight;
  Color get appTextPrimary =>
      isDarkMode ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
  Color get appTextSecondary =>
      isDarkMode ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
  Color get appBorder =>
      isDarkMode ? AppColors.borderDark : AppColors.borderLight;
  Color get appSuccess => AppColors.success;
  Color get appError => AppColors.error;
  Color get appWarning => AppColors.warning;
  Color get appInfo => AppColors.info;
}

