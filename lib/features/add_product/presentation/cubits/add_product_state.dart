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

  const AddProductState({
    this.selectedImage,
    this.title,
    this.description,
    this.category,
    this.price,
    this.discount,
    this.rating,
    this.stock,
  });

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
    bool clearSelectedImage = false,
  }) {
    return AddProductState(
      selectedImage: clearSelectedImage ? null : (selectedImage ?? this.selectedImage),
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      price: price ?? this.price,
      discount: discount ?? this.discount,
      rating: rating ?? this.rating,
      stock: stock ?? this.stock,
    );
  }
}
