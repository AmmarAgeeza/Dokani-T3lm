/// Social login button widget.
/// Displays button with icon and text for Google, Facebook, Apple login.
library;

import '../../../core/util/app_import.dart';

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
        return _buildGoogleButton();
      case SocialLoginType.facebook:
        return _buildFacebookButton();
      case SocialLoginType.apple:
        return _buildAppleButton();
    }
  }

  Widget _buildGoogleButton() {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderGreen, width: 1),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: AppColors.textBlack,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Google Icon (placeholder)
            Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: AppColors.googleRed,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.g_mobiledata,
                size: 16,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Continue with Google',
              style: AppTextStyles.mediumBlack14,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFacebookButton() {
    return Container(
      height: 48,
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
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.facebook, size: 20),
            SizedBox(width: 12),
            Text(
              'Continue with Facebook',
              style: AppTextStyles.mediumWhite14,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppleButton() {
    return Container(
      height: 48,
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
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.apple, size: 20),
            SizedBox(width: 12),
            Text(
              'Continue with Apple',
              style: AppTextStyles.mediumWhite14,
            ),
          ],
        ),
      ),
    );
  }
}
