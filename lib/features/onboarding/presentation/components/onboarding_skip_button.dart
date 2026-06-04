/// Skip button for onboarding screens.
library;

import '../../../../../core/util/app_import.dart';
import '../../../../../core/widgets/app_text_button.dart';

class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppTextButton(
      text: AppStrings.skip,
      onPressed: onPressed,
    );
  }
}
