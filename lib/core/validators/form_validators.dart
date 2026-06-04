/// Form validation barrel export.
/// Exports all validators for easy importing.
library;

import 'email_validator.dart';
import 'name_validator.dart';
import 'password_validator.dart';

// Validators
export 'email_validator.dart';
export 'name_validator.dart';
export 'password_validator.dart';

/// Combined validator functions class.
class FormValidators {
  FormValidators._();

  /// Get email validator for TextFormField
  static String? email(String? value) => EmailValidator.validate(value);

  /// Get password validator for TextFormField
  static String? password(String? value) => PasswordValidator.validate(value);

  /// Get name validator for TextFormField
  static String? name(String? value) => NameValidator.validate(value);

  /// Validate password confirmation (requires original password)
  static String? confirmPassword(String? value, String? originalPassword) =>
      PasswordValidator.validateMatch(originalPassword, value);
}
