import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../providers/exam_providers.dart';
import '../providers/exam_session_provider.dart';
import '../widgets/exam_question_tile.dart';
import '../widgets/exam_taking_parts.dart';

class ExamTakingScreen extends ConsumerStatefulWidget {
  const ExamTakingScreen({super.key, required this.examId});

  final String examId;

  @override
  ConsumerState<ExamTakingScreen> createState() => _ExamTakingScreenState();
}

class _ExamTakingScreenState extends ConsumerState<ExamTakingScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycle) {
    if (lifecycle != AppLifecycleState.inactive &&
        lifecycle != AppLifecycleState.paused &&
        lifecycle != AppLifecycleState.hidden) {
      return;
    }
    final taking = ref.read(examTakingProvider);
    if (taking.submissionId != null &&
        !taking.isSubmitted &&
        taking.deadline != null) {
      ref.read(examTakingProvider.notifier).lockAndSubmit();
    }
  }

  Future<void> _submit() async {
    await ref.read(examTakingProvider.notifier).lockAndSubmit();
  }

  @override
  Widget build(BuildContext context) {
    final bootstrap = ref.watch(examBootstrapProvider(widget.examId));
    final submitted = ref.watch(
      examTakingProvider.select((s) => s.isSubmitted),
    );
    ref.listen(isOnlineProvider, (_, next) {
      if ((next.valueOrNull ?? false) &&
          ref.read(examTakingProvider).offlineSubmitFailed) {
        ref.read(examTakingProvider.notifier).lockAndSubmit();
      }
    });
    return PopScope(
      canPop: submitted,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _submit();
      },
      child: AppAsyncView<void>(
        value: bootstrap,
        onRetry: () => ref.invalidate(examBootstrapProvider(widget.examId)),
        data: (_) => ExamTakingBody(
          examId: widget.examId,
          onSubmit: _submit,
        ),
      ),
    );
  }
}

class ExamTakingBody extends ConsumerWidget {
  const ExamTakingBody({
    super.key,
    required this.examId,
    required this.onSubmit,
  });

  final String examId;
  final Future<void> Function() onSubmit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(examTakingProvider);
    ref.watch(examTickProvider);
    final offline = isOffline(ref);
    if (state.isSubmitted) {
      return ExamConfirmedView(examId: examId);
    }
    final now = ref.read(serverClockProvider).now();
    final deadline = state.deadline;
    final remaining =
        deadline == null ? Duration.zero : deadline.difference(now);
    final timeUp = remaining <= Duration.zero;
    final locked = state.isLocked || timeUp;
    final title = ref.watch(examDetailProvider(examId)).valueOrNull?.exam?.title ??
        'exams_title'.tr();
    return ListView(
      padding: const EdgeInsets.all(Dimensions.paddingMD),
      children: [
        ExamTimerBar(title: title, remaining: remaining, locked: timeUp),
        if (state.offlineSubmitFailed)
          ExamSubmitFailureBanner(offline: offline, onRetry: onSubmit),
        if (state.isLocked && !state.offlineSubmitFailed)
          Padding(
            padding: const EdgeInsets.only(bottom: Dimensions.paddingMD),
            child: Row(
              children: [
                const SizedBox(
                  width: Dimensions.iconSM,
                  height: Dimensions.iconSM,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: Dimensions.paddingSM),
                Expanded(child: Text('exams_submitting'.tr())),
              ],
            ),
          ),
        for (var i = 0; i < state.questions.length; i++)
          ExamQuestionTile(
            index: i,
            question: state.questions[i],
            answer: state.answers[state.questions[i].id],
            flagged: state.flaggedIds.contains(state.questions[i].id),
            enabled: !locked && !state.offlineSubmitFailed,
            onAnswer: (v) => ref
                .read(examTakingProvider.notifier)
                .setAnswer(state.questions[i].id, v),
            onToggleFlag: () => ref
                .read(examTakingProvider.notifier)
                .toggleFlag(state.questions[i].id),
          ),
        const SizedBox(height: Dimensions.paddingMD),
        AppButton(
          label: 'exams_submit'.tr(),
          icon: Icons.send,
          isLoading: state.isLocked && !state.offlineSubmitFailed,
          onPressed: locked || offline ? null : () => _confirmSubmit(context),
        ),
      ],
    );
  }

  Future<void> _confirmSubmit(BuildContext context) async {
    final ok = await confirmAction(
      context,
      titleKey: 'exams_submit',
      messageKey: 'exams_submit_confirm',
      confirmKey: 'exams_submit',
    );
    if (ok) await onSubmit();
  }
}
