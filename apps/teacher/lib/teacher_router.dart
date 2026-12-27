import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import 'features/announcements/presentation/screens/announcements_admin_screen.dart';
import 'features/audit/presentation/screens/audit_log_screen.dart';
import 'features/auth/presentation/screens/teacher_auth_screens.dart';
import 'features/courses/presentation/screens/teacher_course_screens.dart';
import 'features/exams/presentation/screens/teacher_exam_screens.dart';
import 'features/exports/presentation/screens/results_export_screen.dart';
import 'features/homework/presentation/screens/homework_builder_screen.dart';
import 'features/overview/presentation/screens/overview_screen.dart';
import 'features/questions/presentation/screens/question_screens.dart';
import 'features/review_queue/presentation/screens/review_screens.dart';
import 'features/settings/presentation/screens/teacher_settings_screen.dart';
import 'features/staff/presentation/screens/assistants_screen.dart';
import 'features/students/presentation/screens/student_admin_screens.dart';
import 'features/unlocks/presentation/screens/code_screens.dart';
import 'features/videos/presentation/screens/video_upload_screen.dart';

final teacherRouterProvider = Provider<GoRouter>((ref) {
  return buildAppRouter(
    initialLocation: Routes.splash,
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const TeacherSplashScreen()),
      GoRoute(path: Routes.login, builder: (_, _) => const TeacherLoginScreen()),
      GoRoute(
        path: Routes.waitingActivation,
        builder: (_, _) => const WaitingActivationScreen(),
      ),
      GoRoute(path: Routes.updateRequired, builder: (_, _) => const UpdateRequiredScreen()),
      ShellRoute(
        builder: (_, _, child) => MainShellScreen(child: child),
        routes: [
          GoRoute(path: Routes.teacherOverview, builder: (_, _) => const OverviewScreen()),
          GoRoute(path: Routes.teacherCourses, builder: (_, _) => const CoursesManagementScreen()),
          GoRoute(
            path: Routes.teacherCourseEditor,
            builder: (_, s) => CourseEditorScreen(courseId: s.pathParameters['courseId']!),
          ),
          GoRoute(
            path: Routes.teacherLessonEditor,
            builder: (_, s) => LessonEditorScreen(
              courseId: s.pathParameters['courseId']!,
              lessonId: s.pathParameters['lessonId']!,
            ),
          ),
          GoRoute(
            path: Routes.teacherVideoUpload,
            builder: (_, s) => VideoUploadScreen(lessonId: s.pathParameters['lessonId']!),
          ),
          GoRoute(path: Routes.teacherCodes, builder: (_, _) => const CodeGeneratorScreen()),
          GoRoute(
            path: Routes.teacherCodeBatch,
            builder: (_, s) => CodeBatchDetailScreen(batchId: s.pathParameters['batchId']!),
          ),
          GoRoute(path: Routes.teacherQuestions, builder: (_, _) => const QuestionBankScreen()),
          GoRoute(
            path: Routes.teacherQuestionEditor,
            builder: (_, s) => QuestionEditorScreen(questionId: s.pathParameters['questionId']!),
          ),
          GoRoute(
            path: Routes.teacherQuestionImport,
            builder: (_, _) => const QuestionImportScreen(),
          ),
          GoRoute(
            path: Routes.teacherHomeworkBuilder,
            builder: (_, s) => HomeworkBuilderScreen(homeworkId: s.pathParameters['homeworkId']!),
          ),
          GoRoute(
            path: Routes.teacherExamBuilder,
            builder: (_, s) => ExamBuilderScreen(examId: s.pathParameters['examId']!),
          ),
          GoRoute(
            path: Routes.teacherGradeExam,
            builder: (_, s) => GradeExamScreen(examId: s.pathParameters['examId']!),
          ),
          GoRoute(path: Routes.teacherReviewQueue, builder: (_, _) => const ReviewQueueScreen()),
          GoRoute(
            path: Routes.teacherSubmissionReview,
            builder: (_, s) => SubmissionReviewScreen(
              kind: s.pathParameters['kind']!,
              submissionId: s.pathParameters['submissionId']!,
            ),
          ),
          GoRoute(path: Routes.teacherStudents, builder: (_, _) => const StudentsScreen()),
          GoRoute(
            path: Routes.teacherStudentDetail,
            builder: (_, s) => StudentDetailScreen(studentId: s.pathParameters['studentId']!),
          ),
          GoRoute(path: Routes.teacherExports, builder: (_, _) => const ResultsExportScreen()),
          GoRoute(
            path: Routes.teacherAnnouncements,
            builder: (_, _) => const AnnouncementsAdminScreen(),
          ),
          GoRoute(path: Routes.teacherAssistants, builder: (_, _) => const AssistantsScreen()),
          GoRoute(path: Routes.teacherAuditLog, builder: (_, _) => const AuditLogScreen()),
          GoRoute(path: Routes.teacherSettings, builder: (_, _) => const TeacherSettingsScreen()),
        ],
      ),
    ],
  );
});

