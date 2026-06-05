/// Image preview component.
/// Displays the selected image with a remove button overlay.
library;

import 'dart:io';

import 'package:image_picker/image_picker.dart';

import '../../../../core/util/app_import.dart';
import 'remove_button.dart';

class ImagePreview extends StatelessWidget {
  final XFile image;

  const ImagePreview(this.image, {super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(File(image.path), fit: BoxFit.cover),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: RemoveButton(),
        ),
      ],
    );
  }
}
