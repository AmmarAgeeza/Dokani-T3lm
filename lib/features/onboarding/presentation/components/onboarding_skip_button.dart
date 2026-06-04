/// Skip button for onboarding screens.
library;

import '../../../../../core/util/app_import.dart';

class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        AppStrings.skip,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w400,
          fontSize: 14,
          height: 20 / 14,
          color: const Color(0xFF016B47),
        ),
      ),
    );
  }
}
