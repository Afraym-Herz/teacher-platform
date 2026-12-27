import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../../../common/format_utils.dart';

/// One exam question row in the result screen.
class ExamResultCard extends StatelessWidget {
  const ExamResultCard({
    super.key,
    required this.index,
    required this.question,
    required this.submission,
  });

  final int index;
  final ExamQuestion question;
  final ExamSubmission submission;

  @override
  Widget build(BuildContext context) {
    final answer = submission.answers[question.id];
    final review = submission.reviews[question.id];
    return AppSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${index + 1}. ${question.text}',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: Dimensions.paddingSM),
          Text(
            'exams_your_answer'.tr(namedArgs: {
              'answer': answerDisplayText(answer, question.options),
            }),
          ),
          if (question.type == QuestionType.open)
            Padding(
              padding: const EdgeInsets.only(top: Dimensions.paddingXS),
              child: review == null
                  ? Text('common_pending_review'.tr())
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('homework_review_score'.tr(namedArgs: {
                          'score': formatScore(review.score),
                          'max': formatScore(question.points),
                        })),
                        if ((review.comment ?? '').isNotEmpty)
                          Text('homework_review_comment'.tr(namedArgs: {
                            'comment': review.comment!,
                          })),
                      ],
                    ),
            ),
        ],
      ),
    );
  }
}
