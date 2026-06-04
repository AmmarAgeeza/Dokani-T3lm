/// Reusable onboarding page widget.
/// Handles different visual styles for each onboarding page.
library;

import '../../../../core/util/app_import.dart';
import '../../data/models/onboarding_model.dart';
import 'onboarding_next_button.dart';
import 'onboarding_progress_dots.dart';
import 'onboarding_skip_button.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.data,
    required this.currentPage,
    required this.totalPages,
    required this.onNextPressed,
    this.onSkipPressed,
    this.onGetStartedPressed,
  });

  final OnboardingModel data;
  final int currentPage;
  final int totalPages;
  final VoidCallback onNextPressed;
  final VoidCallback? onSkipPressed;
  final VoidCallback? onGetStartedPressed;

  bool get isLastPage => currentPage == totalPages - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button (only for non-last pages)
            if (!isLastPage && onSkipPressed != null)
              Padding(
                padding: const EdgeInsets.only(right: 24, top: 48, bottom: 16),
                child: Align(
                  alignment: Alignment.topRight,
                  child: OnboardingSkipButton(onPressed: onSkipPressed!),
                ),
              )
            else
              const SizedBox(height: 84),

            // Main Content
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Illustration
                  _buildIllustration(),

                  const SizedBox(height: 21),

                  // Text Content
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        Text(
                          data.title,
                          style: AppTextStyles.boldBlack30,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          data.subtitle,
                          style: AppTextStyles.regularGrey70016,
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
                      currentPage: currentPage,
                      totalPages: totalPages,
                    ),
                  ),

                  // Action Button
                  OnboardingNextButton(
                    text: isLastPage
                        ? AppStrings.getStarted
                        : AppStrings.next,
                    onPressed: isLastPage
                        ? onGetStartedPressed ?? onNextPressed
                        : onNextPressed,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    if (data.useDecorativeCircles) {
      return _buildDecorativeCirclesIllustration();
    } else if (data.useCardStyle) {
      return _buildCardIllustration();
    } else {
      return _buildCircularIllustration();
    }
  }

  Widget _buildCircularIllustration() {
    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.grey100,
      ),
      child: ClipOval(
        child: Image.asset(
          data.image,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.search,
              size: 120,
              color: AppColors.primaryGreen,
            );
          },
        ),
      ),
    );
  }

  Widget _buildDecorativeCirclesIllustration() {
    return SizedBox(
      width: 256,
      height: 256,
      child: Stack(
        children: [
          // Background decorative circles
          Positioned.fill(
            child: Align(
              alignment: Alignment.center,
              child: Container(
                width: 256,
                height: 256,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFECFDF5),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Align(
              alignment: Alignment.center,
              child: Container(
                width: 224,
                height: 224,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFD1FAE5).withValues(alpha: 0.5),
                ),
              ),
            ),
          ),

          // Main icon card
          Center(
            child: Transform.rotate(
              angle: -5 * 3.14159 / 180,
              child: Container(
                width: 128,
                height: 128,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      offset: const Offset(0, 20),
                      blurRadius: 25,
                      spreadRadius: -5,
                    ),
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      offset: const Offset(0, 8),
                      blurRadius: 10,
                      spreadRadius: -6,
                    ),
                  ],
                ),
                child: Image.asset(
                  data.image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.local_shipping_outlined,
                      size: 64,
                      color: AppColors.primaryGreen,
                    );
                  },
                ),
              ),
            ),
          ),

          // Small decorative icon
          if (data.secondaryImage != null)
            Positioned(
              right: 0,
              bottom: 12,
              child: Transform.rotate(
                angle: 10 * 3.14159 / 180,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFF006B47),
                    borderRadius: BorderRadius.circular(16),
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
                  child: Image.asset(
                    data.secondaryImage!,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.flash_on,
                        size: 28,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCardIllustration() {
    return Container(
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
          data.image,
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
    );
  }
}
