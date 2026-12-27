import 'package:flutter/material.dart';

class ExamsListScreen extends StatelessWidget {
  const ExamsListScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class ExamRulesScreen extends StatelessWidget {
  const ExamRulesScreen({super.key, required this.examId});
  final String examId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class ExamTakingScreen extends StatelessWidget {
  const ExamTakingScreen({super.key, required this.examId});
  final String examId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class ExamResultScreen extends StatelessWidget {
  const ExamResultScreen({super.key, required this.examId});
  final String examId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

