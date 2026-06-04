/// Text style constants for the application.
/// ALL text styles use Cairo font family.
/// NEVER use google_fonts or external font packages.
library;

import '../../../core/util/app_import.dart';

class AppTextStyles {
  // Cairo Font Family
  static const String fontFamily = 'Cairo';

  // Text Styles - Naming: {weight}{Color}{size}
  // Weight: regular, medium, semiBold, bold
  // Color: White, Black, Grey, Primary, etc.
  // Size: fontSize number

  // Splash Screen
  static const TextStyle boldWhite57 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 57,
    letterSpacing: -1.425,
    color: AppColors.white,
  );

  // Divider/Small Text
  static const TextStyle mediumGrey12 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 12,
    color: AppColors.dividerText,
  );

  // TODO: Add more text styles as needed
  // Headings
  // static const TextStyle h1 = TextStyle(
  //   fontFamily: fontFamily,
  //   fontWeight: FontWeight.w700,
  //   fontSize: 32,
  //   color: AppColors.black,
  // );

  // Body Text
  // static const TextStyle bodyLarge = TextStyle(
  //   fontFamily: fontFamily,
  //   fontWeight: FontWeight.w400,
  //   fontSize: 16,
  //   color: AppColors.grey900,
  // );

  // static const TextStyle bodyMedium = TextStyle(
  //   fontFamily: fontFamily,
  //   fontWeight: FontWeight.w400,
  //   fontSize: 14,
  //   color: AppColors.grey700,
  // );

  // Button Text
  // static const TextStyle button = TextStyle(
  //   fontFamily: fontFamily,
  //   fontWeight: FontWeight.w600,
  //   fontSize: 16,
  //   color: AppColors.white,
  // );

  // Caption
  // static const TextStyle caption = TextStyle(
  //   fontFamily: fontFamily,
  //   fontWeight: FontWeight.w400,
  //   fontSize: 12,
  //   color: AppColors.grey500,
  // );
}
