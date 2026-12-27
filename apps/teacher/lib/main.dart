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
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}

