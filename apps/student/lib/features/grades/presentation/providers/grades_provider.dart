import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

typedef HomeworkGradeRow = ({HomeworkSubmission submission, Homework? homework});
typedef ExamGradeRow = ({ExamSubmission submission, Exam? exam});
typedef GradesOverview = ({
  List<HomeworkGradeRow> homework,
  List<ExamGradeRow> exams,
});

/// Student homework + exam results joined with their assessment metadata.
final studentGradesOverviewProvider =
    FutureProvider<GradesOverview>((ref) async {
  final uid = ref.read(authServiceProvider).currentSession?.uid;
  if (uid == null) {
    return (
      homework: const <HomeworkGradeRow>[],
      exams: const <ExamGradeRow>[],
    );
  }
  final hwSvc = ref.read(homeworkServiceProvider);
  final exSvc = ref.read(examServiceProvider);
  final hwSubs =
      (await hwSvc.getStudentSubmissions(uid)).getOrElse(() => const []);
  final exSubs =
      (await exSvc.getStudentSubmissions(uid)).getOrElse(() => const []);
  final homeworks = <HomeworkGradeRow>[];
  final hwCache = <String, Homework?>{};
  for (final sub in hwSubs) {
    final hw = hwCache.containsKey(sub.homeworkId)
        ? hwCache[sub.homeworkId]
        : hwCache[sub.homeworkId] = (await hwSvc.getHomework(sub.homeworkId))
            .fold((_) => null, (h) => h);
    homeworks.add((submission: sub, homework: hw));
  }
  final exams = <ExamGradeRow>[];
  final exCache = <String, Exam?>{};
  for (final sub in exSubs) {
    final exam = exCache.containsKey(sub.examId)
        ? exCache[sub.examId]
        : exCache[sub.examId] =
            (await exSvc.getExam(sub.examId)).fold((_) => null, (e) => e);
    exams.add((submission: sub, exam: exam));
  }
  return (homework: homeworks, exams: exams);
});
