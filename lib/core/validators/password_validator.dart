/// Password validation utilities.
library;

import '../../../core/util/app_import.dart';

class PasswordValidator {
  PasswordValidator._();

  /// Validate password strength.
  /// Returns error message if invalid, null if valid.
  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return AppErrors.passwordRequired;
    }

    if (value.length < 8) {
      return AppErrors.passwordTooShort;
    }

    // Optional: Add more validation rules
    // if (!value.contains(RegExp(r'[A-Z]'))) {
    //   return 'Password must contain at least one uppercase letter';
    // }

    // if (!value.contains(RegExp(r'[a-z]'))) {
    //   return 'Password must contain at least one lowercase letter';
    // }

    // if (!value.contains(RegExp(r'[0-9]'))) {
    //   return 'Password must contain at least one number';
    // }

    return null;
  }

  /// Validate that two passwords match.
  static String? validateMatch(String? password, String? confirmPassword) {
    if (password != confirmPassword) {
      return AppErrors.passwordMismatch;
    }
    return null;
  }

  /// Check if password has valid strength (returns bool).
  static bool isValid(String password) {
    return validate(password) == null;
  }
}
