/// Text button widget for secondary actions.
/// Used for skip, cancel, and other text-only actions.
library;

import '../../../core/util/app_import.dart';

class AppTextButton extends StatelessWidget {
  const AppTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isEnabled = true,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: isEnabled ? onPressed : null,
      child: Text(
        text,
        style: AppTextStyles.regularPrimary14,
      ),
    );
  }
}
