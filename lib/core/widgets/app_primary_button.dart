/// Primary button widget with shadow and consistent styling.
/// Used for main actions throughout the app.
library;

import '../../../core/util/app_import.dart';

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width = double.infinity,
    this.height = 56,
    this.borderRadius = 8,
    this.isEnabled = true,
    this.textStyle,
    this.useLargeShadow = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final double width;
  final double height;
  final double borderRadius;
  final bool isEnabled;
  final TextStyle? textStyle;
  final bool useLargeShadow;

  @override
  Widget build(BuildContext context) {
    final defaultTextStyle = textStyle ?? AppTextStyles.mediumWhite14;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: isEnabled
            ? useLargeShadow
                ? [
                    BoxShadow(
                      color: AppColors.shadowGreen.withValues(alpha: 0.25),
                      offset: const Offset(0, 10),
                      blurRadius: 15,
                      spreadRadius: -3,
                    ),
                    BoxShadow(
                      color: AppColors.shadowGreen.withValues(alpha: 0.25),
                      offset: const Offset(0, 4),
                      blurRadius: 6,
                      spreadRadius: -4,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: AppColors.buttonPrimary.withValues(alpha: 0.2),
                      offset: const Offset(0, 4),
                      blurRadius: 12,
                    ),
                  ]
            : null,
      ),
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonPrimary,
          foregroundColor: AppColors.white,
          disabledBackgroundColor: AppColors.grey300,
          disabledForegroundColor: AppColors.grey500,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          elevation: 0,
        ),
        child: Text(
          text,
          style: defaultTextStyle,
        ),
      ),
    );
  }
}
