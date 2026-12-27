import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import 'teacher_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp();
  final localStorage = LocalStorageService();
  await localStorage.init();
  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      path: AppLocales.translationsPath,
      fallbackLocale: AppLocales.arabic,
      startLocale: AppLocales.arabic,
      child: ProviderScope(
        overrides: [
          localStorageServiceProvider.overrideWithValue(localStorage),
          shellConfigProvider.overrideWithValue(teacherShellConfig),
          // Clear Bunny Stream API key from keystore on teacher sign-out.
          authServiceProvider.overrideWith(
            (ref) => AuthService(
              repository: ref.watch(authRepositoryProvider),
              onBeforeSignOut: () =>
                  ref.read(secureStorageServiceProvider).clearBunnyApiKey(),
            ),
          ),
        ],
        child: const TeacherApp(),
      ),
    ),
  );
}

const teacherShellConfig = ShellConfig(
  titleKey: 'app_name_teacher',
  homeRoute: Routes.teacherOverview,
  destinations: [
    ShellDestination(
      route: Routes.teacherOverview,
      labelKey: 'overview_title',
      icon: Icons.dashboard,
    ),
    ShellDestination(
      route: Routes.teacherCourses,
      labelKey: 'teacher_nav_courses',
      icon: Icons.menu_book,
    ),
    ShellDestination(
      route: Routes.teacherExams,
      labelKey: 'exams_title',
      icon: Icons.quiz,
    ),
    ShellDestination(
      route: Routes.teacherCodes,
      labelKey: 'unlocks_generate_codes',
      icon: Icons.qr_code_2,
    ),
    ShellDestination(
      route: Routes.teacherQuestions,
      labelKey: 'questions_bank_title',
      icon: Icons.library_books,
    ),
    ShellDestination(
      route: Routes.teacherReviewQueue,
      labelKey: 'review_queue_title',
      icon: Icons.fact_check,
    ),
    ShellDestination(
      route: Routes.teacherStudents,
      labelKey: 'students_title',
      icon: Icons.people,
    ),
    ShellDestination(
      route: Routes.teacherAnnouncements,
      labelKey: 'announcements_title',
      icon: Icons.campaign,
    ),
    ShellDestination(
      route: Routes.teacherExports,
      labelKey: 'teacher_nav_exports',
      icon: Icons.file_download,
    ),
    ShellDestination(
      route: Routes.teacherAssistants,
      labelKey: 'staff_assistants_title',
      icon: Icons.admin_panel_settings,
    ),
    ShellDestination(
      route: Routes.teacherAuditLog,
      labelKey: 'audit_title',
      icon: Icons.history,
    ),
    ShellDestination(
      route: Routes.teacherSettings,
      labelKey: 'settings_title',
      icon: Icons.settings,
    ),
  ],
);

class TeacherApp extends ConsumerWidget {
  const TeacherApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(teacherRouterProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'app_name_teacher'.tr(),
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: router,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(
            textScaler: mq.textScaler.clamp(
              minScaleFactor: 1.0,
              maxScaleFactor: Dimensions.maxTextScale,
            ),
          ),
          child: Consumer(
            builder: (context, ref, _) {
              final online = ref.watch(isOnlineProvider).valueOrNull ?? true;
              return Column(
                children: [
                  ConnectivityBanner(isOnline: online),
                  Expanded(child: child ?? const SizedBox.shrink()),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
