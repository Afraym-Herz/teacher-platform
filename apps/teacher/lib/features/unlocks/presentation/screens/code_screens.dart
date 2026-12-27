import 'package:flutter/material.dart';

class CodeGeneratorScreen extends StatelessWidget {
  const CodeGeneratorScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class CodeBatchDetailScreen extends StatelessWidget {
  const CodeBatchDetailScreen({super.key, required this.batchId});
  final String batchId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

