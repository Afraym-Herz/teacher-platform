import 'package:flutter/material.dart';

import 'app_text_field.dart';

/// Labeled password input with a caller-controlled visibility toggle.
class AppPasswordField extends StatelessWidget {
  const AppPasswordField({
    super.key,
    required this.label,
    required this.controller,
    required this.visible,
    required this.onToggleVisibility,
    this.validator,
    this.onFieldSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final bool visible;
  final VoidCallback onToggleVisibility;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,
      controller: controller,
      obscureText: !visible,
      validator: validator,
      textInputAction: TextInputAction.done,
      onFieldSubmitted: onFieldSubmitted,
      suffixIcon: IconButton(
        tooltip: label,
        icon: Icon(
          visible ? Icons.visibility_off : Icons.visibility,
        ),
        onPressed: onToggleVisibility,
      ),
    );
  }
}
