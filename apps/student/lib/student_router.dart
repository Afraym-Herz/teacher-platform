import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import 'features/auth/presentation/providers/student_auth_provider.dart';
import 'features/auth/presentation/screens/auth_screens.dart';
import 'features/courses/presentation/screens/course_screens.dart';
import 'features/exams/presentation/screens/exam_screens.dart';
import 'features/grades/presentation/screens/grades_overview_screen.dart';
import 'features/home/presentation/screens/home_screen.dart';
import 'features/homework/presentation/screens/homework_screens.dart';
import 'features/notifications/presentation/screens/notification_screens.dart';
import 'features/settings/presentation/screens/settings_screen.dart';
import 'features/unlocks/presentation/screens/unlock_dialog_screen.dart';
import 'features/videos/presentation/screens/my_videos_screen.dart';

class _RouterRefresh extends ChangeNotifier {
  void refresh() => notifyListeners();
}

final studentRouterProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefresh();
  ref.onDispose(refresh.dispose);
  ref.listen(studentAuthSessionProvider, (_, _) => refresh.refresh());
  ref.listen(studentProfileProvider, (_, _) => refresh.refresh());
  ref.listen(studentAuthGateProvider, (_, _) => refresh.refresh());
  ref.listen(updateRequiredProvider, (_, _) => refresh.refresh());

  return buildAppRouter(
    initialLocation: Routes.splash,
    refreshListenable: refresh,
    redirect: (context, state) {
      final loc = state.uri.path;
      final updateRequired = ref.read(updateRequiredProvider).valueOrNull ?? false;
      if (updateRequired) {
        return loc == Routes.updateRequired ? null : Routes.updateRequired;
      }
      if (loc == Routes.updateRequired) return Routes.login;
      final sessionLoading = ref.read(studentAuthSessionProvider).isLoading;
      if (sessionLoading && loc == Routes.splash) return null;
      final gate = ref.read(studentAuthGateProvider).valueOrNull;
      if (gate == null) {
        return loc == Routes.splash ? null : Routes.splash;
      }
      return switch (gate) {
        AuthGateStatus.unauthenticated => const {
            Routes.login,
            Routes.register,
            Routes.forgotPassword,
          }.contains(loc)
              ? null
              : Routes.login,
        AuthGateStatus.needsProfile =>
          loc == Routes.completeProfile ? null : Routes.completeProfile,
        AuthGateStatus.needsEmailVerification =>
          loc == Routes.verifyEmail ? null : Routes.verifyEmail,
        AuthGateStatus.suspended =>
          loc == Routes.suspended ? null : Routes.suspended,
        AuthGateStatus.deviceMismatch =>
          loc == Routes.deviceMismatch ? null : Routes.deviceMismatch,
        AuthGateStatus.ready => _isPreShell(loc)
            ? Routes.home
            : null,
        AuthGateStatus.waitingForActivation => Routes.home,
      };
    },
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: Routes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(path: Routes.register, builder: (_, _) => const RegisterScreen()),
      GoRoute(
        path: Routes.completeProfile,
        builder: (_, _) => const CompleteProfileScreen(),
      ),
      GoRoute(
        path: Routes.forgotPassword,
        builder: (_, _) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: Routes.verifyEmail,
        builder: (_, _) => const VerifyEmailScreen(),
      ),
      GoRoute(path: Routes.suspended, builder: (_, _) => const SuspendedScreen()),
      GoRoute(
        path: Routes.deviceMismatch,
        builder: (_, _) => const DeviceMismatchScreen(),
      ),
      GoRoute(
        path: Routes.updateRequired,
        builder: (_, _) => const UpdateRequiredScreen(),
      ),
      ShellRoute(
        builder: (_, _, child) => MainShellScreen(child: child),
        routes: [
          GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
          GoRoute(path: Routes.myCourses, builder: (_, _) => const MyCoursesScreen()),
          GoRoute(
            path: Routes.courseDetail,
            builder: (_, s) => CourseScreen(courseId: s.pathParameters['courseId']!),
          ),
          GoRoute(
            path: Routes.lessonDetail,
            builder: (_, s) => LessonScreen(
              courseId: s.pathParameters['courseId']!,
              lessonId: s.pathParameters['lessonId']!,
            ),
          ),
          GoRoute(
            path: Routes.unlockLesson,
            pageBuilder: (_, s) => transparentModalRoutePage(
              key: s.pageKey,
              child: UnlockDialogScreen(lessonId: s.pathParameters['lessonId']!),
            ),
          ),
          GoRoute(path: Routes.myVideos, builder: (_, _) => const MyVideosScreen()),
          GoRoute(
            path: Routes.homeworkHistory,
            builder: (_, _) => const HomeworkHistoryScreen(),
          ),
          GoRoute(
            path: Routes.homeworkAttempt,
            builder: (_, s) => HomeworkAttemptScreen(
              homeworkId: s.pathParameters['homeworkId']!,
            ),
          ),
          GoRoute(
            path: Routes.homeworkResult,
            builder: (_, s) => HomeworkResultScreen(
              homeworkId: s.pathParameters['homeworkId']!,
            ),
          ),
          GoRoute(
            path: Routes.revision,
            builder: (_, s) => RevisionScreen(
              homeworkId: s.pathParameters['homeworkId']!,
            ),
          ),
          GoRoute(path: Routes.exams, builder: (_, _) => const ExamsListScreen()),
          GoRoute(
            path: Routes.examRules,
            builder: (_, s) => ExamRulesScreen(examId: s.pathParameters['examId']!),
          ),
          GoRoute(
            path: Routes.examTaking,
            builder: (_, s) => ExamTakingScreen(examId: s.pathParameters['examId']!),
          ),
          GoRoute(
            path: Routes.examResult,
            builder: (_, s) => ExamResultScreen(examId: s.pathParameters['examId']!),
          ),
          GoRoute(path: Routes.grades, builder: (_, _) => const GradesOverviewScreen()),
          GoRoute(
            path: Routes.notifications,
            builder: (_, _) => const NotificationsScreen(),
          ),
          GoRoute(
            path: Routes.announcements,
            builder: (_, _) => const AnnouncementsScreen(),
          ),
          GoRoute(path: Routes.settings, builder: (_, _) => const SettingsScreen()),
        ],
      ),
    ],
  );
});

bool _isPreShell(String loc) => const {
      Routes.splash,
      Routes.login,
      Routes.register,
      Routes.completeProfile,
      Routes.forgotPassword,
      Routes.verifyEmail,
      Routes.suspended,
      Routes.deviceMismatch,
    }.contains(loc);
