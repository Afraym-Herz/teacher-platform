import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/ui_helpers.dart';
import '../providers/redeem_code_provider.dart';

class UnlockDialogScreen extends ConsumerStatefulWidget {
  const UnlockDialogScreen({super.key, required this.lessonId});

  final String lessonId;

  @override
  ConsumerState<UnlockDialogScreen> createState() => _UnlockDialogScreenState();
}

class _UnlockDialogScreenState extends ConsumerState<UnlockDialogScreen> {
  final _formKey = GlobalKey<FormState>();
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final res = await ref.read(redeemCodeProvider.notifier).redeem(
          lessonId: widget.lessonId,
          rawCode: _code.text,
        );
    if (!mounted) return;
    res.fold((f) => showFailure(context, f), (_) {
      showSuccess(context, 'unlocks_success'.tr());
      context.pop(true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(redeemCodeProvider).isLoading;
    final offline = isOffline(ref);
    return Scaffold(
      backgroundColor: AppColors.scrim,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Dimensions.paddingLG),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Dimensions.formMaxWidth),
              child: ZoomIn(
                child: AppSectionCard(
                  padding: const EdgeInsets.all(Dimensions.paddingLG),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Icon(Icons.key, size: Dimensions.iconLG),
                        const SizedBox(height: Dimensions.paddingSM),
                        Text(
                          'unlocks_unlock_title'.tr(),
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: Dimensions.paddingMD),
                        AppTextField(
                          label: 'unlocks_enter_code'.tr(),
                          controller: _code,
                          enabled: !loading,
                          validator: (v) =>
                              AppValidators.nonEmpty(v)?.tr(),
                        ),
                        const SizedBox(height: Dimensions.paddingLG),
                        AppButton(
                          label: 'unlocks_redeem'.tr(),
                          isLoading: loading,
                          onPressed: offline || loading ? null : _submit,
                        ),
                        const SizedBox(height: Dimensions.paddingSM),
                        TextButton(
                          onPressed: () => context.pop(false),
                          child: Text('common_cancel'.tr()),
                        ),
                      ],
                    ),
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
