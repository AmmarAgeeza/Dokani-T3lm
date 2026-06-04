import 'package:dokani_t3lm/core/util/app_import.dart';

class LabelFieldComponent extends StatelessWidget {
  const LabelFieldComponent({
    super.key,
    required this.label,
    required this.controller,
    required this.keyboardType,
    required this.prefixIcon,
    required this.validator,
    required this.hint,
    this.maxLines = 1,
  });
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final Widget prefixIcon;
  final String? Function(String?)? validator;
  final String hint;
  final int? maxLines;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.mediumBlack14),
        const SizedBox(height: 6),
        AppTextFormField(
          controller: controller,
          hint: hint,
          keyboardType: keyboardType,
          prefixIcon: prefixIcon,
          validator: validator,
          maxLines: maxLines,
        ),
      ],
    );
  }
}
