/// Add product screen.
/// Form for adding new products with image upload and validation.
library;

import 'package:dokani_t3lm/features/home/presentation/components/app_header.dart';

import '../../../../core/util/app_import.dart';
import '../components/add_product_header.dart';
import '../components/image_upload_section.dart';
import '../components/price_discount_rate_stock_section.dart';
import '../components/title_description_category_form_section.dart';
import '../cubits/add_product_cubit.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _discountController = TextEditingController();
  final TextEditingController _ratingController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();
  ProductCategory? _selectedCategory;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _discountController.dispose();
    _ratingController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  void _saveProduct() {
    if (_formKey.currentState?.validate() ?? false) {
      final cubit = context.read<AddProductCubit>();
      final state = cubit.state;

      // Validate image separately (not part of form fields)
      if (state.selectedImage == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Product image is required'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      // Log the product data (will be sent to API later)
      log('Product saved successfully:');
      log('Title: ${state.title}');
      log('Description: ${state.description}');
      log('Category: ${state.category}');
      log('Price: \$${state.price}');
      log('Discount: ${state.discount}%');
      log('Rating: ${state.rating}');
      log('Stock: ${state.stock}');
      log('Image: ${state.selectedImage?.path}');

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Product saved successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddProductCubit(),
      child: Scaffold(
        backgroundColor: AppColors.lightBackground,
        appBar: AppHeader(),
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Section
                  const AddProductHeader(),
                  const SizedBox(height: 24),
                  // Image Upload Section
                  const ImageUploadSection(),
                  const SizedBox(height: 24),
                  // Form Section 1: Title, Description, Category
                  TitleDescriptionCategoryFormSection(
                    titleController: _titleController,
                    descriptionController: _descriptionController,
                    selectedCategory: _selectedCategory,
                    onCategoryChanged: (category) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                  ),
                  const SizedBox(height: 24),
                  // Form Section 2: Price, Discount, Rating, Stock
                  PriceDiscountRateStockSection(
                    priceController: _priceController,
                    discountController: _discountController,
                    ratingController: _ratingController,
                    stockController: _stockController,
                  ),
                  const SizedBox(height: 32),
                  // Save Button
                  AppPrimaryButton(
                    text: AppStrings.saveProduct,
                    onPressed: () => _saveProduct(),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
