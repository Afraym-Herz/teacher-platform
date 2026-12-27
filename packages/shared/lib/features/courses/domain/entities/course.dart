/// Pure Dart course entity (`courses/{id}`).
class Course {
  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.order,
    required this.isPublished,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    this.thumbnail,
  });

  final String id;
  final String title;
  final String description;
  final String? thumbnail;
  final int order;
  final bool isPublished;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String createdBy;
}

