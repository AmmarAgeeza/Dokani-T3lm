/// Divider with centered text widget.
/// Displays horizontal line, text, horizontal line.
library;

import '../../../core/util/app_import.dart';

class DividerWithText extends StatelessWidget {
  const DividerWithText({
    super.key,
    required this.text,
    this.padding = const EdgeInsets.symmetric(vertical: 24),
  });

  final String text;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: AppColors.dividerLine,
              thickness: 1,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              text,
              style: AppTextStyles.mediumGrey12,
            ),
          ),
          Expanded(
            child: Divider(
              color: AppColors.dividerLine,
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}
