/// Primary action button for onboarding screens.
library;

import '../../../../../core/util/app_import.dart';
import '../../../../../core/widgets/app_primary_button.dart';

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppPrimaryButton(
      text: text,
      onPressed: onPressed,
      borderRadius: 16,
      textStyle: AppTextStyles.boldWhite18,
      useLargeShadow: true,
    );
  }
}
