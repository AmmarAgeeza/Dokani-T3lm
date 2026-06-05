/// Product validation utilities.
library;

import '../../../core/util/app_import.dart';

class ProductValidators {
  ProductValidators._();

  /// Validate product title (required field).
  /// Returns error message if invalid, null if valid.
  static String? title(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppErrors.productTitleRequired;
    }
    return null;
  }

  /// Validate product description (required field).
  /// Returns error message if invalid, null if valid.
  static String? description(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppErrors.descriptionRequired;
    }
    return null;
  }

  /// Validate product price (required, non-negative decimal).
  /// Returns error message if invalid, null if valid.
  static String? price(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppErrors.priceRequired;
    }
    final price = double.tryParse(value);
    if (price == null || price < 0) {
      return AppErrors.priceInvalid;
    }
    return null;
  }

  /// Validate discount percentage (required, 0-100 range).
  /// Returns error message if invalid, null if valid.
  static String? discount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppErrors.discountRequired;
    }
    final discount = int.tryParse(value);
    if (discount == null || discount < 0 || discount > 100) {
      return AppErrors.discountInvalid;
    }
    return null;
  }

  /// Validate product rating (required, 0-5 range).
  /// Returns error message if invalid, null if valid.
  static String? rating(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppErrors.ratingRequired;
    }
    final rating = double.tryParse(value);
    if (rating == null || rating < 0 || rating > 5) {
      return AppErrors.ratingInvalid;
    }
    return null;
  }

  /// Validate stock count (required, non-negative integer).
  /// Returns error message if invalid, null if valid.
  static String? stock(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppErrors.stockRequired;
    }
    final stock = int.tryParse(value);
    if (stock == null || stock < 0) {
      return AppErrors.stockInvalid;
    }
    return null;
  }
}
