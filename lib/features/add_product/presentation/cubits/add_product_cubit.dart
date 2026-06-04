/// Add product cubit for managing product form state.
/// Handles form field updates and image selection state.
library;

import '../../../../core/util/app_import.dart';
import 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit() : super(const AddProductState());
}
