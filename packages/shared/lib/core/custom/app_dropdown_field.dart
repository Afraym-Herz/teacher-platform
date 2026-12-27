import 'package:flutter/material.dart';

import '../theme/dimensions.dart';

/// Shared dropdown form field with a customizable label builder.
class AppDropdownField<T> extends StatelessWidget {
  const AppDropdownField({
    super.key,
    required this.label,
    required this.items,
    this.value,
    this.onChanged,
    this.labelBuilder,
  });

  final String label;
  final List<T> items;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final String Function(T item)? labelBuilder;

  @override
  Widget build(BuildContext context) {
    final current = items.contains(value) ? value : null;
    return DropdownButtonFormField<T>(
      key: ValueKey('$label-$current'),
      initialValue: current,
      isExpanded: true,
      items: items
          .map(
            (item) => DropdownMenuItem<T>(
              value: item,
              child: Text(
                labelBuilder?.call(item) ?? item.toString(),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.radiusMD),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Dimensions.paddingMD,
          vertical: Dimensions.paddingSM,
        ),
      ),
    );
  }
}
