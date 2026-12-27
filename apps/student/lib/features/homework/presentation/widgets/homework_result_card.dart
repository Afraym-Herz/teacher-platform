import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../../common/format_utils.dart';

/// One graded question row in the homework result screen.
class HomeworkResultCard extends StatelessWidget {
  const HomeworkResultCard({
    super.key,
    required this.index,
    required this.question,
    required this.submission,
    required this.showAnswers,
    required this.answerKey,
  });

  final int index;
  final HomeworkQuestion question;
  final HomeworkSubmission submission;
  final bool showAnswers;
  final HomeworkKey? answerKey;

  @override
  Widget build(BuildContext context) {
    final answer = submission.answers[question.id];
    final review = submission.reviews[question.id];
    final correct = answerKey?.answers[question.id];
    final explanation = answerKey?.explanations[question.id] ?? '';
    final isObjective = question.type != QuestionType.open;
    final reveal = showAnswers && answerKey != null;
    final isCorrect = reveal && correct != null && answer == correct;
    return AppSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${index + 1}. ${question.text}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              if (reveal && isObjective)
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: isCorrect ? AppColors.success : AppColors.error,
                  size: Dimensions.iconSM,
                ),
            ],
          ),
          const SizedBox(height: Dimensions.paddingSM),
          Text(
            'homework_your_answer'.tr(namedArgs: {
              'answer': answerDisplayText(answer, question.options),
            }),
          ),
          if (review != null) ...[
            const SizedBox(height: Dimensions.paddingXS),
            Text(
              'homework_review_score'.tr(namedArgs: {
                'score': formatScore(review.score),
                'max': formatScore(question.points),
              }),
            ),
            if ((review.comment ?? '').isNotEmpty)
              Text(
                'homework_review_comment'.tr(namedArgs: {
                  'comment': review.comment!,
                }),
              ),
          ],
          if (reveal) ...[
            const SizedBox(height: Dimensions.paddingXS),
            Text(
              'homework_correct_answer'.tr(namedArgs: {
                'answer': answerDisplayText(correct, question.options),
              }),
            ),
            if (explanation.isNotEmpty)
              Text(
                'homework_explanation'.tr(namedArgs: {
                  'text': explanation,
                }),
              ),
          ],
        ],
      ),
    );
  }
}
