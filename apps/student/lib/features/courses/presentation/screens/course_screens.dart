import 'package:flutter/material.dart';

class MyCoursesScreen extends StatelessWidget {
  const MyCoursesScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key, required this.courseId});
  final String courseId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class LessonScreen extends StatelessWidget {
  const LessonScreen({
    super.key,
    required this.courseId,
    required this.lessonId,
  });
  final String courseId;
  final String lessonId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

