import '../../../auth/domain/entities/app_user.dart';

/// Row format for UTF-8 BOM Results CSV export (MVP §8).
class ResultExportRow {
  const ResultExportRow({
    required this.studentName,
    required this.courseTitle,
    required this.assessmentTitle,
    required this.kind,
    required this.score,
    required this.maxPoints,
    required this.status,
    required this.submittedAt,
    this.gradedAt,
  });

  final String studentName;
  final String courseTitle;
  final String assessmentTitle;
  final String kind;
  final double score;
  final double maxPoints;
  final String status;
  final DateTime submittedAt;
  final DateTime? gradedAt;
}

/// Filter parameters for staff Students list (paged 50).
class StudentListFilter {
  const StudentListFilter({this.status, this.searchQuery = ''});

  final StudentStatus? status;
  final String searchQuery;
}

