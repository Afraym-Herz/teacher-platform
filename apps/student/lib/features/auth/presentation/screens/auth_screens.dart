import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import '../../../../common/ui_helpers.dart';
import '../providers/student_auth_provider.dart';
import '../widgets/auth_widgets.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ZoomIn(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.school,
                size: Dimensions.iconLG * 2,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: Dimensions.paddingMD),
              Text('app_name_student'.tr()),
              const SizedBox(height: Dimensions.paddingLG),
              const CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final res = await ref.read(studentAuthActionProvider.notifier).signInWithEmail(
          _email.text.trim(),
          _password.text,
        );
    if (!mounted) return;
    res.fold((f) => showFailure(context, f), (_) {});
  }

  Future<void> _google() async {
    final res =
        await ref.read(studentAuthActionProvider.notifier).signInWithGoogle();
    if (!mounted) return;
    res.fold((f) => showFailure(context, f), (_) {});
  }

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(studentAuthActionProvider).isLoading;
    final offline = isOffline(ref);
    final visible = ref.watch(studentPasswordVisibleProvider);
    return AuthScaffold(
      title: 'auth_login'.tr(),
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                label: 'auth_email'.tr(),
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                validator: (v) => AppValidators.email(v)?.tr(),
              ),
              const AuthGap(),
              AppPasswordField(
                label: 'auth_password'.tr(),
                controller: _password,
                visible: visible,
                onToggleVisibility: () => ref
                    .read(studentPasswordVisibleProvider.notifier)
                    .update((v) => !v),
                validator: (v) => AppValidators.password(v)?.tr(),
                onFieldSubmitted: (_) => _submit(),
              ),
            ],
          ),
        ),
        const AuthGap(height: Dimensions.paddingLG),
        AppButton(
          label: 'auth_login'.tr(),
          isLoading: loading,
          onPressed: offline || loading ? null : _submit,
        ),
        const AuthGap(),
        AppButton(
          label: 'auth_google_sign_in'.tr(),
          icon: Icons.g_mobiledata,
          isOutlined: true,
          onPressed: offline || loading ? null : _google,
        ),
        const AuthGap(),
        TextButton(
          onPressed: () => context.push(Routes.forgotPassword),
          child: Text('auth_forgot_password'.tr()),
        ),
        TextButton(
          onPressed: () => context.push(Routes.register),
          child: Text('auth_no_account'.tr()),
        ),
      ],
    );
  }
}

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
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
    final res = await ref.read(studentAuthActionProvider.notifier).registerWithEmail(
          _email.text.trim(),
          _password.text,
        );
    if (!mounted) return;
    res.fold((f) => showFailure(context, f), (_) {});
  }

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(studentAuthActionProvider).isLoading;
    final offline = isOffline(ref);
    final visible = ref.watch(studentPasswordVisibleProvider);
    return AuthScaffold(
      title: 'auth_register'.tr(),
      onBack: () => context.pop(),
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                label: 'auth_email'.tr(),
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                validator: (v) => AppValidators.email(v)?.tr(),
              ),
              const AuthGap(),
              AppPasswordField(
                label: 'auth_password'.tr(),
                controller: _password,
                visible: visible,
                onToggleVisibility: () => ref
                    .read(studentPasswordVisibleProvider.notifier)
                    .update((v) => !v),
                validator: (v) => AppValidators.password(v)?.tr(),
              ),
              const AuthGap(),
              AppTextField(
                label: 'auth_confirm_password'.tr(),
                controller: _confirm,
                obscureText: !visible,
                validator: (v) =>
                    v == _password.text ? null : 'auth_passwords_mismatch'.tr(),
              ),
            ],
          ),
        ),
        const AuthGap(height: Dimensions.paddingLG),
        AppButton(
          label: 'auth_register'.tr(),
          isLoading: loading,
          onPressed: offline || loading ? null : _submit,
        ),
        const AuthGap(),
        TextButton(
          onPressed: () => context.pop(),
          child: Text('auth_have_account'.tr()),
        ),
      ],
    );
  }
}

class CompleteProfileScreen extends ConsumerStatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  ConsumerState<CompleteProfileScreen> createState() =>
      _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends ConsumerState<CompleteProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final res = await ref
        .read(studentAuthActionProvider.notifier)
        .completeProfile(name: _name.text, phone: _phone.text);
    if (!mounted) return;
    res.fold((f) => showFailure(context, f), (_) {
      ref.invalidate(studentAuthGateProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(studentAuthActionProvider).isLoading;
    final offline = isOffline(ref);
    return AuthScaffold(
      title: 'auth_complete_profile'.tr(),
      icon: Icons.person_outline,
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                label: 'auth_name'.tr(),
                controller: _name,
                validator: (v) => AppValidators.nonEmpty(v)?.tr(),
              ),
              const AuthGap(),
              AppTextField(
                label: 'auth_phone'.tr(),
                controller: _phone,
                keyboardType: TextInputType.phone,
                validator: (v) => AppValidators.phone(v)?.tr(),
              ),
            ],
          ),
        ),
        const AuthGap(height: Dimensions.paddingLG),
        AppButton(
          label: 'common_save'.tr(),
          isLoading: loading,
          onPressed: offline || loading ? null : _submit,
        ),
        const AuthGap(),
        TextButton(
          onPressed: () => ref.read(studentAuthActionProvider.notifier).signOut(),
          child: Text('auth_sign_out'.tr()),
        ),
      ],
    );
  }
}

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final res = await ref
        .read(studentAuthActionProvider.notifier)
        .sendPasswordReset(_email.text.trim());
    if (!mounted) return;
    res.fold((f) => showFailure(context, f), (_) {
      showSuccess(context, 'auth_reset_sent'.tr());
    });
  }

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(studentAuthActionProvider).isLoading;
    final offline = isOffline(ref);
    return AuthScaffold(
      title: 'auth_forgot_password'.tr(),
      icon: Icons.lock_reset,
      onBack: () => context.pop(),
      children: [
        Form(
          key: _formKey,
          child: AppTextField(
            label: 'auth_email'.tr(),
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            validator: (v) => AppValidators.email(v)?.tr(),
          ),
        ),
        const AuthGap(height: Dimensions.paddingLG),
        AppButton(
          label: 'auth_send_reset'.tr(),
          isLoading: loading,
          onPressed: offline || loading ? null : _submit,
        ),
      ],
    );
  }
}

class VerifyEmailScreen extends ConsumerWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loading = ref.watch(studentAuthActionProvider).isLoading;
    final offline = isOffline(ref);
    final email = ref.watch(studentAuthSessionProvider).valueOrNull?.email ?? '';
    return AuthScaffold(
      title: 'auth_verify_email_title'.tr(),
      subtitle: 'auth_verify_email_body'.tr(),
      icon: Icons.mark_email_unread_outlined,
      children: [
        if (email.isNotEmpty)
          Text(email, textAlign: TextAlign.center),
        const AuthGap(height: Dimensions.paddingLG),
        AppButton(
          label: 'auth_resend_verification'.tr(),
          isLoading: loading,
          onPressed: offline || loading
              ? null
              : () async {
                  final res = await ref
                      .read(studentAuthActionProvider.notifier)
                      .resendVerification();
                  if (!context.mounted) return;
                  res.fold((f) => showFailure(context, f), (_) {
                    showSuccess(context, 'auth_resend_sent'.tr());
                  });
                },
        ),
        const AuthGap(),
        AppButton(
          label: 'auth_i_verified'.tr(),
          isOutlined: true,
          onPressed: offline || loading
              ? null
              : () async {
                  final res = await ref
                      .read(studentAuthActionProvider.notifier)
                      .reloadSession();
                  if (!context.mounted) return;
                  res.fold((f) => showFailure(context, f), (session) {
                    if (!(session?.emailVerified ?? false)) {
                      showFailure(context, 'auth_not_verified'.tr());
                    }
                  });
                },
        ),
        const AuthGap(),
        TextButton(
          onPressed: () => ref.read(studentAuthActionProvider.notifier).signOut(),
          child: Text('auth_sign_out'.tr()),
        ),
      ],
    );
  }
}

class SuspendedScreen extends ConsumerWidget {
  const SuspendedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthScaffold(
      title: 'auth_suspended_title'.tr(),
      subtitle: 'auth_suspended_body'.tr(),
      icon: Icons.block,
      children: [
        AppButton(
          label: 'common_retry'.tr(),
          isOutlined: true,
          onPressed: () {
            ref.read(studentAuthActionProvider.notifier).refreshGate();
            ref.invalidate(studentProfileProvider);
          },
        ),
        const AuthGap(),
        AppButton(
          label: 'auth_sign_out'.tr(),
          isOutlined: true,
          onPressed: () => ref.read(studentAuthActionProvider.notifier).signOut(),
        ),
      ],
    );
  }
}

class DeviceMismatchScreen extends ConsumerWidget {
  const DeviceMismatchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthScaffold(
      title: 'auth_device_mismatch_title'.tr(),
      subtitle: 'auth_device_mismatch_body'.tr(),
      icon: Icons.devices_other,
      children: [
        AppButton(
          label: 'common_retry'.tr(),
          isOutlined: true,
          onPressed: () {
            ref.read(studentAuthActionProvider.notifier).refreshGate();
            ref.invalidate(studentAuthGateProvider);
          },
        ),
        const AuthGap(),
        AppButton(
          label: 'auth_sign_out'.tr(),
          isOutlined: true,
          onPressed: () => ref.read(studentAuthActionProvider.notifier).signOut(),
        ),
      ],
    );
  }
}
