/// Shared input validators returning translation keys or `null` if valid.
abstract final class AppValidators {
  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _phonePattern = RegExp(r'^\+?[0-9]{8,15}$');

  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty || !_emailPattern.hasMatch(trimmed)) {
      return 'error_validation';
    }
    return null;
  }

  static String? password(String? value) {
    if ((value ?? '').length < 6) return 'error_validation';
    return null;
  }

  static String? phone(String? value) {
    final cleaned = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (!_phonePattern.hasMatch(cleaned)) return 'error_validation';
    return null;
  }

  static String? nonEmpty(String? value) {
    if ((value?.trim() ?? '').isEmpty) return 'error_validation';
    return null;
  }
}

