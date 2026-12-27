import 'package:flutter/material.dart';

class ReviewQueueScreen extends StatelessWidget {
  const ReviewQueueScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

class SubmissionReviewScreen extends StatelessWidget {
  const SubmissionReviewScreen({
    super.key,
    required this.kind,
    required this.submissionId,
  });
  final String kind;
  final String submissionId;
  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

