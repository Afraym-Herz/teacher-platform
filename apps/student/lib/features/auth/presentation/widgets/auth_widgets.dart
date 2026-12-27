import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

/// Centered auth layout shared by student sign-in, register and gate screens.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    this.subtitle,
    required this.children,
    this.icon = Icons.school_outlined,
    this.onBack,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;
  final IconData icon;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: onBack == null
          ? null
          : AppBar(leading: BackButton(onPressed: onBack)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Dimensions.paddingLG),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: Dimensions.formMaxWidth,
              ),
              child: ZoomIn(
                child: AppSectionCard(
                  padding: const EdgeInsets.all(Dimensions.paddingLG),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(icon, size: Dimensions.iconLG * 2, color: scheme.primary),
                      const SizedBox(height: Dimensions.paddingMD),
                      Text(
                        'app_name_student'.tr(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: scheme.primary,
                            ),
                      ),
                      const SizedBox(height: Dimensions.paddingSM),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: Dimensions.paddingSM),
                        Text(
                          subtitle!,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                      const SizedBox(height: Dimensions.paddingLG),
                      ...children,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small vertical spacer used between auth form controls.
class AuthGap extends StatelessWidget {
  const AuthGap({super.key, this.height = Dimensions.paddingMD});

  final double height;

  @override
  Widget build(BuildContext context) => SizedBox(height: height);
}
