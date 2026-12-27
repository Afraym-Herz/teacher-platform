import 'package:flutter/material.dart';

class QuestionBankScreen extends StatelessWidget {
  const QuestionBankScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class QuestionEditorScreen extends StatelessWidget {
  const QuestionEditorScreen({super.key, required this.questionId});
  final String questionId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class QuestionImportScreen extends StatelessWidget {
  const QuestionImportScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

