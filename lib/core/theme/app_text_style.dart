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
  // Color: White, Black, Grey, Primary, Error, etc.
  // Size: fontSize number

  // ========== Large Text ==========
  static const TextStyle boldWhite57 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 57,
    letterSpacing: -1.425,
    color: AppColors.white,
  );

  static const TextStyle boldBlack30 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 30,
    height: 36 / 30,
    letterSpacing: -0.75,
    color: AppColors.textBlack,
  );

  static const TextStyle semiBoldBlack28 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 28,
    height: 36 / 28,
    letterSpacing: -0.7,
    color: AppColors.textBlack,
  );

  static const TextStyle boldWhite18 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 18,
    height: 28 / 18,
    color: AppColors.white,
  );

  // ========== Body Text ==========
  static const TextStyle regularGrey70016 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 26 / 16,
    color: AppColors.textGrey700,
  );

  static const TextStyle regularGrey16 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 24 / 16,
    letterSpacing: 0.5,
    color: AppColors.textGrey,
  );

  static const TextStyle regularBlack16 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    color: AppColors.textBlack,
  );

  static const TextStyle regularGrey50016 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    color: AppColors.grey500,
  );

  // ========== Medium Text ==========
  static const TextStyle regularGrey14 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: AppColors.textGrey,
  );

  static const TextStyle mediumGrey14 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: AppColors.textGrey,
  );

  static const TextStyle mediumWhite14 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: AppColors.white,
  );

  static const TextStyle mediumBlack14 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: AppColors.textBlack,
  );

  static const TextStyle regularPrimary14 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 20 / 14,
    color: AppColors.textPrimary,
  );

  static const TextStyle mediumPrimary14 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14,
    color: AppColors.textPrimary,
  );

  // ========== Small Text ==========
  static const TextStyle mediumGrey12 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 12,
    color: AppColors.dividerText,
  );

  static const TextStyle mediumPrimary12 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w500,
    fontSize: 12,
    color: AppColors.textPrimary,
  );

  static const TextStyle regularError12 = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    color: AppColors.textError,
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
