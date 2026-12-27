/// Route paths shared by Student and Teacher apps.
abstract final class Routes {
  // Common auth/system
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String completeProfile = '/complete-profile';
  static const String forgotPassword = '/forgot-password';
  static const String verifyEmail = '/verify-email';
  static const String suspended = '/suspended';
  static const String deviceMismatch = '/device-mismatch';
  static const String waitingActivation = '/waiting-activation';
  static const String updateRequired = '/update-required';

  // Student app
  static const String home = '/home';
  static const String myCourses = '/courses';
  static const String courseDetail = '/courses/:courseId';
  static const String lessonDetail = '/courses/:courseId/lessons/:lessonId';
  static const String unlockLesson = '/unlock/:lessonId';
  static const String myVideos = '/my-videos';
  static const String homeworkHistory = '/homework';
  static const String homeworkAttempt = '/homework/:homeworkId/attempt';
  static const String homeworkResult = '/homework/:homeworkId/result';
  static const String revision = '/revision/:homeworkId';
  static const String exams = '/exams';
  static const String examRules = '/exams/:examId/rules';
  static const String examTaking = '/exams/:examId/take';
  static const String examResult = '/exams/:examId/result';
  static const String grades = '/grades';
  static const String notifications = '/notifications';
  static const String announcements = '/announcements';
  static const String settings = '/settings';

  // Teacher app
  static const String teacherOverview = '/overview';
  static const String teacherCourses = '/manage/courses';
  static const String teacherCourseEditor = '/manage/courses/:courseId';
  static const String teacherLessonEditor =
      '/manage/courses/:courseId/lessons/:lessonId';
  static const String teacherVideoUpload = '/manage/lessons/:lessonId/video';
  static const String teacherCodes = '/manage/codes';
  static const String teacherCodeBatch = '/manage/codes/:batchId';
  static const String teacherQuestions = '/manage/questions';
  static const String teacherQuestionEditor = '/manage/questions/:questionId';
  static const String teacherQuestionImport = '/manage/questions/import';
  static const String teacherHomeworkBuilder = '/manage/homeworks/:homeworkId';
  static const String teacherExams = '/manage/exams';
  static const String teacherExamBuilder = '/manage/exams/:examId';
  static const String teacherGradeExam = '/manage/exams/:examId/grade';
  static const String teacherReviewQueue = '/manage/review-queue';
  static const String teacherSubmissionReview =
      '/manage/review/:kind/:submissionId';
  static const String teacherStudents = '/manage/students';
  static const String teacherStudentDetail = '/manage/students/:studentId';
  static const String teacherExports = '/manage/exports';
  static const String teacherAnnouncements = '/manage/announcements';
  static const String teacherAssistants = '/manage/assistants';
  static const String teacherAuditLog = '/manage/audit-log';
  static const String teacherSettings = '/manage/settings';
}

