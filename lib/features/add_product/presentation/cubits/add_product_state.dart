/// Add product screen state for managing form data.
/// Tracks product form fields, selected image, and validation state.
library;

import 'package:image_picker/image_picker.dart';

import '../../../../core/util/app_import.dart';

class AddProductState extends Equatable {
  final XFile? selectedImage;
  final String? title;
  final String? description;
  final String? category;
  final String? price;
  final String? discount;
  final String? rating;
  final String? stock;
  final bool isFormValid;
  final Map<String, String?> fieldErrors;

  const AddProductState({
    this.selectedImage,
    this.title,
    this.description,
    this.category,
    this.price,
    this.discount,
    this.rating,
    this.stock,
    this.isFormValid = false,
    this.fieldErrors = const {},
  });

  /// Predefined grocery categories
  static const List<String> groceryCategories = [
    'Vegetables',
    'Fruits',
    'Dairy',
    'Bakery',
    'Meat & Poultry',
    'Seafood',
    'Pantry Staples',
    'Beverages',
    'Snacks',
    'Frozen',
    'Organic',
    'Other',
  ];

  @override
  List<Object?> get props => [
        selectedImage,
        title,
        description,
        category,
        price,
        discount,
        rating,
        stock,
        isFormValid,
        fieldErrors,
      ];

  AddProductState copyWith({
    XFile? selectedImage,
    String? title,
    String? description,
    String? category,
    String? price,
    String? discount,
    String? rating,
    String? stock,
    bool? isFormValid,
    Map<String, String?>? fieldErrors,
  }) {
    return AddProductState(
      selectedImage: selectedImage ?? this.selectedImage,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      price: price ?? this.price,
      discount: discount ?? this.discount,
      rating: rating ?? this.rating,
      stock: stock ?? this.stock,
      isFormValid: isFormValid ?? this.isFormValid,
      fieldErrors: fieldErrors ?? this.fieldErrors,
    );
  }
}
