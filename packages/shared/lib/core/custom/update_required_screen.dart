import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/dimensions.dart';
import 'app_button.dart';

/// Blocking screen shown when the installed app is below `min_app_version`.
class UpdateRequiredScreen extends StatelessWidget {
  const UpdateRequiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Dimensions.formMaxWidth),
          child: Padding(
            padding: const EdgeInsets.all(Dimensions.paddingLG),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.system_update,
                  size: Dimensions.iconLG * 2,
                ),
                const SizedBox(height: Dimensions.paddingLG),
                Text(
                  'common_update_required_title'.tr(),
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: Dimensions.paddingSM),
                Text(
                  'common_update_required_body'.tr(),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: Dimensions.paddingLG),
                AppButton(
                  label: 'common_update_now'.tr(),
                  icon: Icons.open_in_new,
                  onPressed: () => launchUrl(
                    Uri.parse('market://details?id=${_packageName(context)}'),
                    mode: LaunchMode.externalApplication,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _packageName(BuildContext context) =>
      Theme.of(context).platform == TargetPlatform.android
          ? 'com.example.student_app'
          : '';
}
