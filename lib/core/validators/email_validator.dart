/// Email validation utilities.
library;

import '../../../core/util/app_import.dart';

class EmailValidator {
  EmailValidator._();

  /// Validate email format.
  /// Returns error message if invalid, null if valid.
  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return AppErrors.emailRequired;
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return AppErrors.emailInvalid;
    }

    return null;
  }

  /// Check if email has valid format (returns bool).
  static bool isValid(String email) {
    return validate(email) == null;
  }
}
