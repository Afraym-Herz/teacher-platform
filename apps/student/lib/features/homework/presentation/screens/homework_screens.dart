import 'package:flutter/material.dart';

class HomeworkHistoryScreen extends StatelessWidget {
  const HomeworkHistoryScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class HomeworkAttemptScreen extends StatelessWidget {
  const HomeworkAttemptScreen({super.key, required this.homeworkId});
  final String homeworkId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class HomeworkResultScreen extends StatelessWidget {
  const HomeworkResultScreen({super.key, required this.homeworkId});
  final String homeworkId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class RevisionScreen extends StatelessWidget {
  const RevisionScreen({super.key, required this.homeworkId});
  final String homeworkId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

