/// Onboarding Page 3 - Manage Ingredients.
library;

import '../../../../../core/util/app_import.dart';
import '../components/onboarding_next_button.dart';
import '../components/onboarding_progress_dots.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({
    super.key,
    required this.onGetStartedPressed,
  });

  final VoidCallback onGetStartedPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header (empty - no skip button on last page)
            const SizedBox(height: 84),

            // Main Content
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Illustration - Card style
                  Container(
                    width: 256,
                    height: 256,
                    margin: const EdgeInsets.only(bottom: 48),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          offset: const Offset(0, 10),
                          blurRadius: 15,
                          spreadRadius: -3,
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          offset: const Offset(0, 4),
                          blurRadius: 6,
                          spreadRadius: -4,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.asset(
                        AppImages.onboardingManage,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.inventory_2_outlined,
                            size: 120,
                            color: AppColors.primaryGreen,
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 21),

                  // Text Content
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        Text(
                          AppStrings.manageIngredients,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w700,
                            fontSize: 30,
                            height: 36 / 30,
                            letterSpacing: -0.75,
                            color: const Color(0xFF111827),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppStrings.discoverProductsDesc,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            height: 26 / 16,
                            color: const Color(0xFF6B7280),
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 3,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 24, 32, 48),
              child: Column(
                children: [
                  // Progress Dots
                  Padding(
                    padding: const EdgeInsets.only(bottom: 32),
                    child: OnboardingProgressDots(
                      currentPage: 2,
                      totalPages: 3,
                    ),
                  ),

                  // Get Started Button
                  OnboardingNextButton(
                    text: AppStrings.getStarted,
                    onPressed: onGetStartedPressed,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
