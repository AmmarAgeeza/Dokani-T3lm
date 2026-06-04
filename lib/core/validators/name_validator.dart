/// Name validation utilities.
library;

import '../../../core/util/app_import.dart';

class NameValidator {
  NameValidator._();

  /// Validate name field.
  /// Returns error message if invalid, null if valid.
  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return AppErrors.nameRequired;
    }

    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }

    // Optional: Check for special characters
    // if (value.contains(RegExp(r'[0-9]'))) {
    //   return 'Name cannot contain numbers';
    // }

    return null;
  }

  /// Check if name is valid (returns bool).
  static bool isValid(String name) {
    return validate(name) == null;
  }
}
