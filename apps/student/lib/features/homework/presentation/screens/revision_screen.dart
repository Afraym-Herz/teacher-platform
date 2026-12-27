import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../../../../common/format_utils.dart';
import '../../../../common/widgets/question_input_card.dart';
import '../providers/homework_providers.dart';

class RevisionScreen extends ConsumerWidget {
  const RevisionScreen({super.key, required this.homeworkId});

  final String homeworkId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(revisionDetailProvider(homeworkId));
    return AppAsyncView(
      value: async,
      onRetry: () => ref.invalidate(revisionDetailProvider(homeworkId)),
      data: (data) {
        final hw = data.homework;
        if (hw == null) {
          return const AppEmptyState(messageKey: 'common_not_found');
        }
        final answers = ref.watch(revisionAnswersProvider(homeworkId));
        final checked = ref.watch(revisionCheckedProvider(homeworkId));
        return ListView(
          padding: const EdgeInsets.all(Dimensions.paddingMD),
          children: [
            Text(hw.title, style: Theme.of(context).textTheme.titleLarge),
            Text('revision_subtitle'.tr()),
            const SizedBox(height: Dimensions.paddingMD),
            if (data.questions.isEmpty)
              const AppEmptyState(messageKey: 'homework_empty')
            else
              for (var i = 0; i < data.questions.length; i++)
                _RevisionQuestionCard(
                  index: i,
                  question: data.questions[i],
                  answer: answers[data.questions[i].id],
                  isChecked: checked.contains(data.questions[i].id),
                  onAnswer: (v) => ref
                      .read(revisionAnswersProvider(homeworkId).notifier)
                      .state = {...answers, data.questions[i].id: v},
                  onCheck: () => ref
                      .read(revisionCheckedProvider(homeworkId).notifier)
                      .state = {...checked, data.questions[i].id},
                ),
          ],
        );
      },
    );
  }
}

class _RevisionQuestionCard extends StatelessWidget {
  const _RevisionQuestionCard({
    required this.index,
    required this.question,
    required this.answer,
    required this.isChecked,
    required this.onAnswer,
    required this.onCheck,
  });

  final int index;
  final HomeworkQuestion question;
  final Object? answer;
  final bool isChecked;
  final ValueChanged<Object?> onAnswer;
  final VoidCallback onCheck;

  @override
  Widget build(BuildContext context) {
    final feedback = isChecked
        ? RevisionLogic.checkAnswer(question: question, studentAnswer: answer)
        : null;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QuestionInputCard(
          header: Text('${index + 1}.'),
          questionText: question.text,
          type: question.type,
          points: question.points,
          options: question.options,
          value: answer,
          enabled: !isChecked,
          onChanged: onAnswer,
        ),
        if (feedback == null)
          Padding(
            padding: const EdgeInsets.only(bottom: Dimensions.paddingMD),
            child: AppButton(
              label: 'revision_check'.tr(),
              isOutlined: true,
              onPressed: answer == null ? null : onCheck,
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.only(bottom: Dimensions.paddingMD),
            child: AppSectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(
                        feedback.isCorrect ? Icons.check_circle : Icons.cancel,
                        color: feedback.isCorrect
                            ? AppColors.success
                            : scheme.error,
                      ),
                      const SizedBox(width: Dimensions.paddingSM),
                      Text(
                        feedback.isCorrect
                            ? 'revision_correct'.tr()
                            : 'revision_wrong'.tr(),
                      ),
                    ],
                  ),
                  const SizedBox(height: Dimensions.paddingSM),
                  Text(
                    'revision_correct_answer_short'.tr(namedArgs: {
                      'answer': answerDisplayText(
                        feedback.correctAnswer,
                        question.options,
                      ),
                    }),
                  ),
                  if (feedback.explanation.isNotEmpty) ...[
                    const SizedBox(height: Dimensions.paddingXS),
                    Text('revision_explanation'.tr(namedArgs: {
                      'text': feedback.explanation,
                    })),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}
