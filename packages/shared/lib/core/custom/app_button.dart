import 'package:flutter/material.dart';

import '../theme/dimensions.dart';

/// Shared primary/secondary button with built-in loading state.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final disabled = isLoading || onPressed == null;
    final child = isLoading
        ? const SizedBox(
            width: Dimensions.iconSM,
            height: Dimensions.iconSM,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: Dimensions.iconSM),
                const SizedBox(width: Dimensions.paddingSM),
              ],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          );
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size(double.infinity, Dimensions.controlHeight),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.radiusMD),
        ),
      ),
    );
    if (isOutlined) {
      return OutlinedButton(
        onPressed: disabled ? null : onPressed,
        style: style,
        child: child,
      );
    }
    return FilledButton(
      onPressed: disabled ? null : onPressed,
      style: style,
      child: child,
    );
  }
}
