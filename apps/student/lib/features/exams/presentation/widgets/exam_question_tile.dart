import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../../common/widgets/question_input_card.dart';

/// One exam question with flag toggle and disabled state after locking.
class ExamQuestionTile extends StatelessWidget {
  const ExamQuestionTile({
    super.key,
    required this.index,
    required this.question,
    required this.answer,
    required this.flagged,
    required this.enabled,
    required this.onAnswer,
    required this.onToggleFlag,
  });

  final int index;
  final ExamQuestion question;
  final Object? answer;
  final bool flagged;
  final bool enabled;
  final ValueChanged<Object?> onAnswer;
  final VoidCallback onToggleFlag;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: Dimensions.paddingSM),
      child: QuestionInputCard(
        header: Row(
          children: [
            Text('${index + 1}.'),
            const Spacer(),
            IconButton(
              tooltip: 'exams_flag'.tr(),
              onPressed: enabled ? onToggleFlag : null,
              icon: Icon(
                flagged ? Icons.flag : Icons.outlined_flag,
                color: flagged ? scheme.error : null,
              ),
            ),
          ],
        ),
        questionText: question.text,
        type: question.type,
        points: question.points,
        options: question.options,
        value: answer,
        enabled: enabled,
        onChanged: onAnswer,
        footer: flagged
            ? Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  'exams_flagged'.tr(),
                  style: TextStyle(color: scheme.error),
                ),
              )
            : null,
      ),
    );
  }
}
