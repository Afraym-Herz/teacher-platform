import 'package:shared/shared.dart';

/// Lightweight date/time and score formatters using Western digits.
String formatDateTime(DateTime? value) {
  if (value == null) return '';
  final local = value.toLocal();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${local.year}-${two(local.month)}-${two(local.day)} '
      '${two(local.hour)}:${two(local.minute)}';
}

String formatDate(DateTime? value) {
  if (value == null) return '';
  final local = value.toLocal();
  String two(int n) => n.toString().padLeft(2, '0');
  return '${local.year}-${two(local.month)}-${two(local.day)}';
}

String formatScore(double? value) {
  if (value == null) return '-';
  if (value == value.roundToDouble()) return value.toInt().toString();
  return value.toStringAsFixed(1);
}

String formatDuration(int seconds) {
  final safe = seconds < 0 ? 0 : seconds;
  final hours = safe ~/ 3600;
  final minutes = (safe % 3600) ~/ 60;
  final secs = safe % 60;
  String two(int n) => n.toString().padLeft(2, '0');
  if (hours > 0) return '$hours:${two(minutes)}:${two(secs)}';
  return '${two(minutes)}:${two(secs)}';
}

String formatCountdown(Duration remaining) {
  if (remaining.isNegative) return '00:00';
  final total = remaining.inSeconds;
  final minutes = total ~/ 60;
  final secs = total % 60;
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(minutes)}:${two(secs)}';
}

/// Serializes an answer value from Firestore into readable text.
String answerDisplayText(Object? answer, List<QuestionOption> options) {
  if (answer == null) return '-';
  if (answer is bool) return answer ? 'True' : 'False';
  if (answer is String) {
    for (final option in options) {
      if (option.id == answer) return option.text;
    }
    return answer;
  }
  return answer.toString();
}

String submissionStatusKey(SubmissionStatus status) => switch (status) {
      SubmissionStatus.submitted => 'homework_status_submitted',
      SubmissionStatus.needsReview => 'common_pending_review',
      SubmissionStatus.graded => 'homework_status_graded',
    };

String examSubmissionStatusKey(ExamSubmissionStatus status) => switch (status) {
      ExamSubmissionStatus.inProgress => 'exams_in_progress',
      ExamSubmissionStatus.submitted => 'exams_submitted',
      ExamSubmissionStatus.needsReview => 'common_pending_review',
      ExamSubmissionStatus.graded => 'homework_status_graded',
    };
