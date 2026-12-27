/// Protected PDF attachment metadata stored inside `lessons/{id}`.
class LessonAttachment {
  const LessonAttachment({
    required this.attachmentId,
    required this.name,
    required this.storagePath,
    required this.contentType,
    required this.size,
  });

  final String attachmentId;
  final String name;
  final String storagePath;
  final String contentType;
  final int size;
}

