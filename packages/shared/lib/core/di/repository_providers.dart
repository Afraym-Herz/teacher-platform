import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/audit/data/repositories/firebase_audit_repository.dart';
import '../../features/audit/domain/repositories/audit_repository.dart';
import '../../features/audit/domain/services/audit_service.dart';
import '../../features/auth/data/datasources/firebase_auth_remote_datasource.dart';
import '../../features/auth/data/datasources/firebase_staff_datasource.dart';
import '../../features/auth/data/datasources/firebase_user_datasource.dart';
import '../../features/auth/data/repositories/firebase_auth_repository.dart';
import '../../features/auth/data/repositories/firebase_staff_repository.dart';
import '../../features/auth/data/repositories/firebase_student_profile_repository.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/repositories/staff_repository.dart';
import '../../features/auth/domain/repositories/student_profile_repository.dart';
import '../../features/auth/domain/services/auth_service.dart';
import '../../features/auth/domain/services/device_service.dart';
import '../../features/auth/domain/services/staff_service.dart';
import '../../features/courses/data/datasources/firebase_course_datasource.dart';
import '../../features/courses/data/repositories/firebase_course_repository.dart';
import '../../features/courses/domain/repositories/course_repository.dart';
import '../../features/courses/domain/services/course_service.dart';
import '../../features/exams/data/repositories/firebase_exam_repository.dart';
import '../../features/exams/domain/repositories/exam_repository.dart';
import '../../features/exams/domain/services/exam_service.dart';
import '../../features/homework/data/repositories/firebase_homework_repository.dart';
import '../../features/homework/domain/repositories/homework_repository.dart';
import '../../features/homework/domain/services/homework_service.dart';
import '../../features/notifications/data/repositories/firebase_notification_repository.dart';
import '../../features/notifications/domain/entities/notification_entities.dart';
import '../../features/notifications/domain/repositories/notification_repository.dart';
import '../../features/notifications/domain/services/notification_service.dart';
import '../../features/questions/data/repositories/firebase_question_bank_repository.dart';
import '../../features/questions/domain/repositories/question_bank_repository.dart';
import '../../features/questions/domain/services/question_bank_service.dart';
import '../../features/students/data/repositories/firebase_student_admin_repository.dart';
import '../../features/students/domain/repositories/student_admin_repository.dart';
import '../../features/students/domain/services/student_admin_service.dart';
import '../../features/unlocks/data/repositories/firebase_unlock_repository.dart';
import '../../features/unlocks/domain/repositories/unlock_repository.dart';
import '../../features/unlocks/domain/services/unlock_service.dart';
import '../../features/videos/data/datasources/bunny_stream_datasource.dart';
import '../../features/videos/data/repositories/firebase_video_repository.dart';
import '../../features/videos/domain/repositories/video_repository.dart';
import '../../features/videos/domain/services/video_service.dart';
import 'core_providers.dart';

typedef _AuditLogger = Future<void> Function(
  String action,
  String targetType,
  String targetId,
  Map<String, dynamic> details,
);

_AuditLogger _makeAuditLogger(Ref ref) => (action, type, id, details) async {
      final actor = ref.read(currentActorProvider);
      if (actor == null) return;
      await ref.read(auditServiceProvider).logAction(
            actorId: actor.uid,
            actorRole: actor.role,
            action: action,
            targetType: type,
            targetId: id,
            details: details,
          );
    };

// Repositories
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => FirebaseAuthRepository(
    FirebaseAuthRemoteDatasource(auth: ref.watch(firebaseAuthProvider)),
  ),
);

final studentProfileRepositoryProvider = Provider<StudentProfileRepository>(
  (ref) => FirebaseStudentProfileRepository(
    FirebaseUserDatasource(ref.watch(firestoreProvider)),
  ),
);

final staffRepositoryProvider = Provider<StaffRepository>(
  (ref) => FirebaseStaffRepository(
    FirebaseStaffDatasource(ref.watch(firestoreProvider)),
  ),
);

final auditRepositoryProvider = Provider<AuditRepository>(
  (ref) => FirebaseAuditRepository(ref.watch(firestoreProvider)),
);

final courseRepositoryProvider = Provider<CourseRepository>(
  (ref) => FirebaseCourseRepository(
    FirebaseCourseDatasource(
      firestore: ref.watch(firestoreProvider),
      storage: ref.watch(firebaseStorageProvider),
    ),
  ),
);

final videoRepositoryProvider = Provider<VideoRepository>(
  (ref) => FirebaseVideoRepository(
    firestore: ref.watch(firestoreProvider),
    bunnyDatasource: BunnyStreamDatasource(
      secureStorage: ref.watch(secureStorageServiceProvider),
    ),
  ),
);

final unlockRepositoryProvider = Provider<UnlockRepository>(
  (ref) => FirebaseUnlockRepository(ref.watch(firestoreProvider)),
);

final questionBankRepositoryProvider = Provider<QuestionBankRepository>(
  (ref) => FirebaseQuestionBankRepository(
    firestore: ref.watch(firestoreProvider),
    storage: ref.watch(firebaseStorageProvider),
  ),
);

final homeworkRepositoryProvider = Provider<HomeworkRepository>(
  (ref) => FirebaseHomeworkRepository(
    firestore: ref.watch(firestoreProvider),
    localStorage: ref.watch(localStorageServiceProvider),
  ),
);

final examRepositoryProvider = Provider<ExamRepository>(
  (ref) => FirebaseExamRepository(
    firestore: ref.watch(firestoreProvider),
    localStorage: ref.watch(localStorageServiceProvider),
  ),
);

final notificationRepositoryProvider = Provider<NotificationRepository>(
  (ref) => FirebaseNotificationRepository(ref.watch(firestoreProvider)),
);

final studentAdminRepositoryProvider = Provider<StudentAdminRepository>(
  (ref) => FirebaseStudentAdminRepository(ref.watch(firestoreProvider)),
);

// Services
final auditServiceProvider = Provider<AuditService>(
  (ref) => AuditService(ref.watch(auditRepositoryProvider)),
);

final authServiceProvider = Provider<AuthService>(
  (ref) => AuthService(repository: ref.watch(authRepositoryProvider)),
);

final deviceServiceProvider = Provider<DeviceService>(
  (ref) => DeviceService(
    profileRepository: ref.watch(studentProfileRepositoryProvider),
    resolveDeviceId: () => ref.read(deviceIdServiceProvider).getHashedDeviceId(),
    logAudit: _makeAuditLogger(ref),
  ),
);

final staffServiceProvider = Provider<StaffService>(
  (ref) => StaffService(
    repository: ref.watch(staffRepositoryProvider),
    logAudit: _makeAuditLogger(ref),
  ),
);

final courseServiceProvider = Provider<CourseService>(
  (ref) => CourseService(
    ref.watch(courseRepositoryProvider),
    auditLogger: _makeAuditLogger(ref),
  ),
);

final videoServiceProvider = Provider<VideoService>(
  (ref) => VideoService(ref.watch(videoRepositoryProvider)),
);

final unlockServiceProvider = Provider<UnlockService>(
  (ref) => UnlockService(
    repository: ref.watch(unlockRepositoryProvider),
    logAudit: _makeAuditLogger(ref),
    onUnlockGranted: (studentUid, lessonId) async {
      await ref.read(notificationServiceProvider).sendToStudent(
            uid: studentUid,
            title: 'Lesson unlocked',
            body: 'A lesson has been unlocked for you.',
            type: NotificationType.unlock,
            refId: lessonId,
          );
    },
  ),
);

final questionBankServiceProvider = Provider<QuestionBankService>(
  (ref) => QuestionBankService(
    repository: ref.watch(questionBankRepositoryProvider),
    logAudit: _makeAuditLogger(ref),
  ),
);

final homeworkServiceProvider = Provider<HomeworkService>(
  (ref) => HomeworkService(
    repository: ref.watch(homeworkRepositoryProvider),
    serverClock: ref.watch(serverClockProvider),
    logAudit: _makeAuditLogger(ref),
    onPublished: (homework) async {
      if (homework.isRevision) return;
      final uidsRes =
          await ref.read(studentAdminServiceProvider).getAllActiveStudentUids();
      final uids = uidsRes.getOrElse(() => const []);
      if (uids.isEmpty) return;
      await ref.read(notificationServiceProvider).fanOutToStudents(
            studentUids: uids,
            title: 'New homework',
            body: homework.title,
            type: NotificationType.newHomework,
            refId: homework.id,
          );
    },
    onReviewFinished: (studentUid, submissionId) async {
      await ref.read(notificationServiceProvider).sendToStudent(
            uid: studentUid,
            title: 'Homework graded',
            body: 'Your homework has been reviewed and graded.',
            type: NotificationType.homeworkGraded,
            refId: submissionId,
          );
    },
  ),
);

final examServiceProvider = Provider<ExamService>(
  (ref) => ExamService(
    repository: ref.watch(examRepositoryProvider),
    serverClock: ref.watch(serverClockProvider),
    logAudit: _makeAuditLogger(ref),
    onPublished: (exam) async {
      final uidsRes =
          await ref.read(studentAdminServiceProvider).getAllActiveStudentUids();
      final uids = uidsRes.getOrElse(() => const []);
      if (uids.isEmpty) return;
      await ref.read(notificationServiceProvider).fanOutToStudents(
            studentUids: uids,
            title: 'New exam',
            body: exam.title,
            type: NotificationType.newExam,
            refId: exam.id,
          );
    },
    onGraded: (exam, submissions) async {
      final notified = <String>{};
      for (final sub in submissions) {
        if (!notified.add(sub.studentId)) continue;
        await ref.read(notificationServiceProvider).sendToStudent(
              uid: sub.studentId,
              title: 'Exam graded',
              body: exam.title,
              type: NotificationType.examGraded,
              refId: sub.id,
            );
      }
    },
    onReviewFinished: (studentUid, submissionId) async {
      await ref.read(notificationServiceProvider).sendToStudent(
            uid: studentUid,
            title: 'Exam result updated',
            body: 'Your exam has been reviewed and graded.',
            type: NotificationType.examGraded,
            refId: submissionId,
          );
    },
  ),
);

final notificationServiceProvider = Provider<NotificationService>(
  (ref) => NotificationService(
    repository: ref.watch(notificationRepositoryProvider),
    logAudit: _makeAuditLogger(ref),
  ),
);

final studentAdminServiceProvider = Provider<StudentAdminService>(
  (ref) => StudentAdminService(
    repository: ref.watch(studentAdminRepositoryProvider),
    logAudit: _makeAuditLogger(ref),
  ),
);

