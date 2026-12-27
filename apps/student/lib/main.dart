import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import 'student_router.dart';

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
          shellConfigProvider.overrideWithValue(studentShellConfig),
        ],
        child: const StudentApp(),
      ),
    ),
  );
}

const studentShellConfig = ShellConfig(
  titleKey: 'app_name_student',
  homeRoute: Routes.home,
  destinations: [
    ShellDestination(route: Routes.home, labelKey: 'home_title', icon: Icons.home),
    ShellDestination(
      route: Routes.myCourses,
      labelKey: 'courses_my_courses',
      icon: Icons.menu_book,
    ),
    ShellDestination(
      route: Routes.myVideos,
      labelKey: 'videos_my_videos',
      icon: Icons.play_circle,
    ),
    ShellDestination(
      route: Routes.homeworkHistory,
      labelKey: 'homework_history',
      icon: Icons.assignment,
    ),
    ShellDestination(
      route: Routes.exams,
      labelKey: 'exams_title',
      icon: Icons.quiz,
    ),
    ShellDestination(
      route: Routes.grades,
      labelKey: 'grades_title',
      icon: Icons.grade,
    ),
    ShellDestination(
      route: Routes.notifications,
      labelKey: 'notifications_title',
      icon: Icons.notifications,
    ),
    ShellDestination(
      route: Routes.announcements,
      labelKey: 'announcements_title',
      icon: Icons.campaign,
    ),
    ShellDestination(
      route: Routes.settings,
      labelKey: 'settings_title',
      icon: Icons.settings,
    ),
  ],
);

class StudentApp extends ConsumerWidget {
  const StudentApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(studentRouterProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'app_name_student'.tr(),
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
