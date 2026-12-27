import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../../../../common/ui_helpers.dart';
import '../../../auth/presentation/providers/student_auth_provider.dart';
import '../providers/student_settings_provider.dart';
import '../widgets/settings_sections.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(studentProfileProvider).valueOrNull;
    return ListView(
      padding: const EdgeInsets.all(Dimensions.paddingMD),
      children: [
        const AppFormFrame(child: _ProfileForm()),
        if (profile != null)
          Padding(
            padding: const EdgeInsets.only(bottom: Dimensions.paddingMD),
            child: Text(
              '${'auth_email'.tr()}: ${profile.email}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        const AppFormFrame(child: StudentPasswordSection()),
        const SizedBox(height: Dimensions.paddingSM),
        const AppFormFrame(child: LanguageSection()),
        const SizedBox(height: Dimensions.paddingSM),
        AppSectionCard(
          title: 'settings_privacy_policy'.tr(),
          child: Text('settings_privacy_body'.tr()),
        ),
        const SizedBox(height: Dimensions.paddingSM),
        const StudentSignOutButton(),
      ],
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm();

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  bool _prefilled = false;

  @override
  void initState() {
    super.initState();
    _prefill(ref.read(studentProfileProvider).valueOrNull);
    ref.listenManual(studentProfileProvider, (_, next) {
      if (!_prefilled) _prefill(next.valueOrNull);
    });
  }

  void _prefill(AppUser? profile) {
    if (profile == null || _prefilled) return;
    _prefilled = true;
    _name.text = profile.name;
    _phone.text = profile.phone;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final res = await ref.read(studentSettingsProvider.notifier).updateProfile(
          name: _name.text,
          phone: _phone.text,
        );
    if (!mounted) return;
    res.fold((f) => showFailure(context, f), (_) {
      ref.invalidate(studentProfileProvider);
      showSuccess(context, 'settings_profile_saved'.tr());
    });
  }

  @override
  Widget build(BuildContext context) {
    _prefill(ref.watch(studentProfileProvider).valueOrNull);
    final loading = ref.watch(studentSettingsProvider).isLoading;
    final offline = isOffline(ref);
    return AppSectionCard(
      title: 'settings_profile_title'.tr(),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              label: 'auth_name'.tr(),
              controller: _name,
              enabled: !loading,
              validator: (v) => AppValidators.nonEmpty(v)?.tr(),
            ),
            const SizedBox(height: Dimensions.paddingSM),
            AppTextField(
              label: 'auth_phone'.tr(),
              controller: _phone,
              keyboardType: TextInputType.phone,
              enabled: !loading,
              validator: (v) => AppValidators.phone(v)?.tr(),
            ),
            const SizedBox(height: Dimensions.paddingMD),
            AppButton(
              label: 'common_save'.tr(),
              isLoading: loading,
              onPressed: offline || loading ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}
