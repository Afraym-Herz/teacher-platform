/// Builds concrete navigation paths from `Routes` patterns.
abstract final class AppPaths {
  static String course(String courseId) => '/courses/$courseId';

  static String lesson(String courseId, String lessonId) =>
      '/courses/$courseId/lessons/$lessonId';

  static String unlock(String lessonId) => '/unlock/$lessonId';

  static String homeworkAttempt(String homeworkId) =>
      '/homework/$homeworkId/attempt';

  static String homeworkResult(String homeworkId) =>
      '/homework/$homeworkId/result';

  static String revision(String homeworkId) => '/revision/$homeworkId';

  static String examRules(String examId) => '/exams/$examId/rules';

  static String examTaking(String examId) => '/exams/$examId/take';

  static String examResult(String examId) => '/exams/$examId/result';
}
