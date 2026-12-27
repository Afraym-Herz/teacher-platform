/// Shared Firestore collections, field names, statuses, paths, and limits.
abstract final class FirebaseConstants {
  // Collections
  static const String staff = 'staff';
  static const String staffRequests = 'staffRequests';
  static const String users = 'users';
  static const String unlocks = 'unlocks';
  static const String progress = 'progress';
  static const String deadlines = 'deadlines';
  static const String notifications = 'notifications';
  static const String items = 'items';
  static const String announcements = 'announcements';
  static const String courses = 'courses';
  static const String lessons = 'lessons';
  static const String lessonVideos = 'lessonVideos';
  static const String unlockCodes = 'unlockCodes';
  static const String codeBatches = 'codeBatches';
  static const String questions = 'questions';
  static const String homeworks = 'homeworks';
  static const String homeworkKeys = 'homeworkKeys';
  static const String homeworkSubmissions = 'homeworkSubmissions';
  static const String exams = 'exams';
  static const String examKeys = 'examKeys';
  static const String examSubmissions = 'examSubmissions';
  static const String auditLogs = 'auditLogs';
  static const String meta = '_meta';
  static const String hasSubmissionsDoc = 'hasSubmissions';

  // Status & enum wire values
  static const String roleTeacher = 'teacher';
  static const String roleAssistant = 'assistant';
  static const String userActive = 'active';
  static const String userSuspended = 'suspended';
  static const String staffPending = 'pending';
  static const String staffApproved = 'approved';
  static const String codeUnused = 'unused';
  static const String codeUsed = 'used';
  static const String codeRevoked = 'revoked';
  static const String unlockSourceCode = 'code';
  static const String unlockSourceGrant = 'grant';
  static const String videoUploading = 'uploading';
  static const String videoProcessing = 'processing';
  static const String videoReady = 'ready';
  static const String videoFailed = 'failed';
  static const String statusDraft = 'draft';
  static const String statusPublished = 'published';
  static const String statusGraded = 'graded';
  static const String statusSubmitted = 'submitted';
  static const String statusNeedsReview = 'needsReview';
  static const String statusInProgress = 'inProgress';
  static const String kindHomework = 'homework';
  static const String kindRevision = 'revision';

  // Storage prefixes
  static const String attachmentsPrefix = 'attachments';
  static const String questionImagesPrefix = 'questionImages';
  static const String questionImagesBank = 'bank';
  static const String questionImagesHomeworks = 'homeworks';
  static const String questionImagesExams = 'exams';

  // Limits & domain constants
  static const int batchChunkSize = 400;
  static const int whereInChunkSize = 10;
  static const int pageStudents = 50;
  static const int pageSubmissions = 100;
  static const int pageNotifications = 30;
  static const int pageQuestions = 50;
  static const int pageAuditLogs = 50;
  static const int pageMyVideos = 20;
  static const int maxAttachmentBytes = 20 * 1024 * 1024;
  static const int examAutosaveSeconds = 8;
  static const int examGraceSeconds = 5;
  static const int progressSaveSeconds = 15;
  static const double videoCompletionRatio = 0.90;
  static const int searchDebounceMs = 500;
  static const List<double> playbackSpeeds = [0.75, 1.0, 1.25, 1.5, 2.0];
  static const String remoteConfigMinVersion = 'min_app_version';
  static const String bunnyProvider = 'bunny';
}

