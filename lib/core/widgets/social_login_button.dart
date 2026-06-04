/// Social login button widget.
/// Displays button with icon and text for Google, Facebook, Apple login.
library;

import '../../../core/util/app_import.dart';
import 'social_login_icon.dart';

enum SocialLoginType {
  google,
  facebook,
  apple,
}

class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({
    super.key,
    required this.type,
    required this.onPressed,
  });

  final SocialLoginType type;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case SocialLoginType.google:
        return _buildButton(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderGreen, width: 1),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          foregroundColor: AppColors.textBlack,
          icon: const SocialLoginIcon(type: SocialLoginIconType.google),
          text: AppStrings.continueWithGoogle,
          textStyle: AppTextStyles.mediumBlack14,
        );
      case SocialLoginType.facebook:
        return _buildButton(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.facebookBlue,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                offset: const Offset(0, 1),
                blurRadius: 1,
              ),
            ],
          ),
          foregroundColor: Colors.white,
          icon: const SocialLoginIcon(type: SocialLoginIconType.facebook),
          text: AppStrings.continueWithFacebook,
          textStyle: AppTextStyles.mediumWhite14,
        );
      case SocialLoginType.apple:
        return _buildButton(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.black,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                offset: const Offset(0, 1),
                blurRadius: 1,
              ),
            ],
          ),
          foregroundColor: Colors.white,
          icon: const SocialLoginIcon(type: SocialLoginIconType.apple),
          text: AppStrings.continueWithApple,
          textStyle: AppTextStyles.mediumWhite14,
        );
    }
  }

  Widget _buildButton({
    required BoxDecoration decoration,
    required Color foregroundColor,
    required Widget icon,
    required String text,
    required TextStyle textStyle,
  }) {
    return Container(
      height: 48,
      decoration: decoration,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: foregroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 12),
            Text(
              text,
              style: textStyle,
            ),
          ],
        ),
      ),
    );
  }
}
