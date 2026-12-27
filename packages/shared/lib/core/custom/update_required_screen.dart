import 'package:flutter/material.dart';

/// Placeholder blocking screen shown when app version < `min_app_version`.
class UpdateRequiredScreen extends StatelessWidget {
  const UpdateRequiredScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(body: SizedBox.shrink());
}

