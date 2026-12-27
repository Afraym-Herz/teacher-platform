import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

/// Renders a question with MCQ, True/False, or open-answer input.
class QuestionInputCard extends StatelessWidget {
  const QuestionInputCard({
    super.key,
    required this.questionText,
    required this.type,
    required this.points,
    this.options = const [],
    this.value,
    this.onChanged,
    this.enabled = true,
    this.header,
    this.footer,
  });

  final String questionText;
  final QuestionType type;
  final double points;
  final List<QuestionOption> options;
  final Object? value;
  final ValueChanged<Object?>? onChanged;
  final bool enabled;
  final Widget? header;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) ...[header!, const SizedBox(height: Dimensions.paddingSM)],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  questionText,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              const SizedBox(width: Dimensions.paddingSM),
              Text('${points.toStringAsFixed(points == points.roundToDouble() ? 0 : 1)} pts'),
            ],
          ),
          const SizedBox(height: Dimensions.paddingSM),
          if (type == QuestionType.open)
            _OpenAnswerField(
              key: ValueKey('open-${questionText.hashCode}'),
              value: value,
              enabled: enabled,
              onChanged: onChanged,
            )
          else
            ..._choiceTiles(),
          if (footer != null) ...[
            const SizedBox(height: Dimensions.paddingSM),
            footer!,
          ],
        ],
      ),
    );
  }

  List<Widget> _choiceTiles() {
    if (type == QuestionType.truefalse) {
      return [
        _ChoiceTile(
          text: 'True',
          selected: value == true,
          enabled: enabled,
          onTap: () => onChanged?.call(true),
        ),
        _ChoiceTile(
          text: 'False',
          selected: value == false,
          enabled: enabled,
          onTap: () => onChanged?.call(false),
        ),
      ];
    }
    return [
      for (final option in options)
        _ChoiceTile(
          text: option.text,
          selected: value == option.id,
          enabled: enabled,
          onTap: () => onChanged?.call(option.id),
        ),
    ];
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.text,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final String text;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: Dimensions.paddingXS),
      child: InkWell(
        borderRadius: BorderRadius.circular(Dimensions.radiusMD),
        onTap: enabled ? onTap : null,
        child: Container(
          padding: const EdgeInsets.all(Dimensions.paddingSM),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.radiusMD),
            border: Border.all(
              color: selected ? scheme.primary : Theme.of(context).dividerColor,
              width: selected ? 2 : 1,
            ),
            color: selected ? scheme.primaryContainer.withValues(alpha: 0.35) : null,
          ),
          child: Row(
            children: [
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                color: selected ? scheme.primary : scheme.outline,
                size: Dimensions.iconSM,
              ),
              const SizedBox(width: Dimensions.paddingSM),
              Expanded(child: Text(text)),
            ],
          ),
        ),
      ),
    );
  }
}

class _OpenAnswerField extends StatelessWidget {
  const _OpenAnswerField({
    super.key,
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  final Object? value;
  final bool enabled;
  final ValueChanged<Object?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: value is String ? value! as String : '',
      enabled: enabled,
      maxLines: 4,
      onChanged: (v) => onChanged?.call(v),
      decoration: InputDecoration(
        hintText: 'Type your answer...',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dimensions.radiusMD),
        ),
      ),
    );
  }
}
