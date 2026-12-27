import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

import '../providers/student_settings_provider.dart';

/// Language switcher for Arabic/English with immediate RTL/LTR update.
class LanguageSection extends StatelessWidget {
  const LanguageSection({super.key});

  @override
  Widget build(BuildContext context) {
    final current = context.locale.languageCode;
    return AppSectionCard(
      title: 'settings_language'.tr(),
      child: Wrap(
        spacing: Dimensions.paddingSM,
        children: [
          ChoiceChip(
            label: const Text('ar'),
            selected: current == 'ar',
            onSelected: (selected) {
              if (selected) context.setLocale(AppLocales.arabic);
            },
          ),
          ChoiceChip(
            label: const Text('EN'),
            selected: current == 'en',
            onSelected: (selected) {
              if (selected) context.setLocale(AppLocales.english);
            },
          ),
        ],
      ),
    );
  }
}

/// Password change form using the shared password field.
class StudentPasswordSection extends ConsumerStatefulWidget {
  const StudentPasswordSection({super.key});

  @override
  ConsumerState<StudentPasswordSection> createState() =>
      _StudentPasswordSectionState();
}

class _StudentPasswordSectionState
    extends ConsumerState<StudentPasswordSection> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_password.text != _confirm.text) {
      showFailure(context, 'auth_passwords_mismatch'.tr());
      return;
    }
    final res = await ref
        .read(studentSettingsProvider.notifier)
        .changePassword(_password.text);
    if (!mounted) return;
    res.fold((f) => showFailure(context, f), (_) {
      _password.clear();
      _confirm.clear();
      showSuccess(context, 'settings_password_changed'.tr());
    });
  }

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(studentSettingsProvider).isLoading;
    final offline = isOffline(ref);
    final visible = ref.watch(studentPasswordChangeVisibleProvider);
    return AppSectionCard(
      title: 'settings_change_password'.tr(),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppPasswordField(
              label: 'settings_new_password'.tr(),
              controller: _password,
              visible: visible,
              onToggleVisibility: () => ref
                  .read(studentPasswordChangeVisibleProvider.notifier)
                  .update((v) => !v),
              validator: (v) => AppValidators.password(v)?.tr(),
            ),
            const SizedBox(height: Dimensions.paddingSM),
            AppTextField(
              label: 'auth_confirm_password'.tr(),
              controller: _confirm,
              obscureText: !visible,
              validator: (v) =>
                  v == _password.text ? null : 'auth_passwords_mismatch'.tr(),
            ),
            const SizedBox(height: Dimensions.paddingMD),
            AppButton(
              label: 'settings_change_password'.tr(),
              isLoading: loading,
              onPressed: offline || loading ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}

/// Sign-out action with confirmation.
class StudentSignOutButton extends ConsumerWidget {
  const StudentSignOutButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppButton(
      label: 'auth_sign_out'.tr(),
      icon: Icons.logout,
      isOutlined: true,
      onPressed: () async {
        final ok = await confirmAction(
          context,
          titleKey: 'auth_sign_out',
          confirmKey: 'auth_sign_out',
        );
        if (!ok || !context.mounted) return;
        final res =
            await ref.read(studentSettingsProvider.notifier).signOut();
        if (!context.mounted) return;
        res.fold((f) => showFailure(context, f), (_) {});
      },
    );
  }
}
