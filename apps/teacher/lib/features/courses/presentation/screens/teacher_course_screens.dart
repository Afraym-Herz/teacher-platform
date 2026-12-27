import 'package:flutter/material.dart';

class CoursesManagementScreen extends StatelessWidget {
  const CoursesManagementScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class CourseEditorScreen extends StatelessWidget {
  const CourseEditorScreen({super.key, required this.courseId});
  final String courseId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class LessonEditorScreen extends StatelessWidget {
  const LessonEditorScreen({
    super.key,
    required this.courseId,
    required this.lessonId,
  });
  final String courseId;
  final String lessonId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

