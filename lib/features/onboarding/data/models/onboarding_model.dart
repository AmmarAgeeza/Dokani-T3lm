/// Onboarding page data model.
/// Contains the content for each onboarding screen.
library;

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';

class OnboardingModel {
  const OnboardingModel({
    required this.image,
    required this.title,
    required this.subtitle,
    this.secondaryImage,
    this.useCardStyle = false,
    this.useDecorativeCircles = false,
  });

  final String image;
  final String title;
  final String subtitle;
  final String? secondaryImage;
  final bool useCardStyle;
  final bool useDecorativeCircles;

  /// List of all onboarding pages data.
  static const List<OnboardingModel> pages = [
    OnboardingModel(
      image: AppImages.onboardingDiscover,
      title: AppStrings.discoverProducts,
      subtitle: AppStrings.discoverProductsDesc,
    ),
    OnboardingModel(
      image: AppImages.onboardingFastDelivery,
      title: AppStrings.fastDelivery,
      subtitle: AppStrings.discoverProductsDesc,
      secondaryImage: AppImages.onboardingFastDeliverySmall,
      useDecorativeCircles: true,
    ),
    OnboardingModel(
      image: AppImages.onboardingManage,
      title: AppStrings.manageIngredients,
      subtitle: AppStrings.discoverProductsDesc,
      useCardStyle: true,
    ),
  ];
}
