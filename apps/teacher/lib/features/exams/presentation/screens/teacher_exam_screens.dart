import 'package:flutter/material.dart';

class ExamBuilderScreen extends StatelessWidget {
  const ExamBuilderScreen({super.key, required this.examId});
  final String examId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class GradeExamScreen extends StatelessWidget {
  const GradeExamScreen({super.key, required this.examId});
  final String examId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

