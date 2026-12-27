import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final studentGradesOverviewProvider = FutureProvider<
    ({
      List<HomeworkSubmission> homeworkSubmissions,
      List<ExamSubmission> examSubmissions,
    })>((ref) async {
  final uid = ref.read(authServiceProvider).currentSession?.uid;
  if (uid == null) {
    return (
      homeworkSubmissions: <HomeworkSubmission>[],
      examSubmissions: <ExamSubmission>[],
    );
  }
  final hw = (await ref.read(homeworkServiceProvider).getStudentSubmissions(uid))
      .getOrElse(() => const []);
  final ex = (await ref.read(examServiceProvider).getStudentSubmissions(uid))
      .getOrElse(() => const []);
  return (homeworkSubmissions: hw, examSubmissions: ex);
});
