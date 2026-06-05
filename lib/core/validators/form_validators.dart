/// Form validation barrel export.
/// Exports all validators for easy importing.
library;

import 'email_validator.dart';
import 'name_validator.dart';
import 'password_validator.dart';
import 'product_validators.dart';

// Validators
export 'email_validator.dart';
export 'name_validator.dart';
export 'password_validator.dart';
export 'product_validators.dart';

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

  // Product Validators

  /// Get product title validator for TextFormField
  static String? productTitle(String? value) => ProductValidators.title(value);

  /// Get description validator for TextFormField
  static String? description(String? value) => ProductValidators.description(value);

  /// Get price validator for TextFormField
  static String? price(String? value) => ProductValidators.price(value);

  /// Get discount validator for TextFormField
  static String? discount(String? value) => ProductValidators.discount(value);

  /// Get rating validator for TextFormField
  static String? rating(String? value) => ProductValidators.rating(value);

  /// Get stock validator for TextFormField
  static String? stock(String? value) => ProductValidators.stock(value);
}
