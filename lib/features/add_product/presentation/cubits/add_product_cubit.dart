/// Add product cubit for managing product form state.
/// Handles form field updates and image selection state.
library;

import 'package:image_picker/image_picker.dart';

import '../../../../core/util/app_import.dart';
import 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit() : super(const AddProductState());

  final ImagePicker _imagePicker = ImagePicker();

  /// Pick image from camera
  Future<void> pickImageFromCamera() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      if (image != null) {
        emit(state.copyWith(selectedImage: image));
      }
    } catch (e) {
      log('Error picking image from camera: $e', level: 1000);
    }
  }

  /// Pick image from gallery
  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (image != null) {
        emit(state.copyWith(selectedImage: image));
      }
    } catch (e) {
      log('Error picking image from gallery: $e', level: 1000);
    }
  }

  /// Remove selected image
  void removeImage() => emit(state.copyWith(clearSelectedImage: true));
}
