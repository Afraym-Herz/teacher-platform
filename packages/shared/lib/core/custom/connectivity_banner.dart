import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/dimensions.dart';

/// Offline banner shown above app content whenever connectivity drops.
class ConnectivityBanner extends StatelessWidget {
  const ConnectivityBanner({super.key, required this.isOnline});

  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    if (isOnline) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      color: AppColors.warning,
      padding: const EdgeInsets.symmetric(
        horizontal: Dimensions.paddingMD,
        vertical: Dimensions.paddingXS,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.wifi_off,
            color: AppColors.white,
            size: Dimensions.iconSM,
          ),
          const SizedBox(width: Dimensions.paddingSM),
          Expanded(
            child: Text(
              'common_offline_banner'.tr(),
              style: const TextStyle(color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }
}
