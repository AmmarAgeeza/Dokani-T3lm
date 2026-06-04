/// Central import barrel for the application.
/// All common imports are centralized here to avoid repetitive imports across files.
library;

// ============================================================================
// FRAMEWORK & STATE MANAGEMENT
// ============================================================================
export 'package:flutter/material.dart';
export 'package:flutter/widgets.dart';
export 'package:flutter_bloc/flutter_bloc.dart';

// ============================================================================
// UTILITIES & PACKAGES
// ============================================================================
export 'package:equatable/equatable.dart';
export 'package:get_it/get_it.dart';
export 'package:flutter_svg/flutter_svg.dart';
export 'package:cached_network_image/cached_network_image.dart';
// dartz - selectively export to avoid conflicts with Flutter's State
export 'package:dartz/dartz.dart' show Either, Left, Right;

// ============================================================================
// LOGGING
// ============================================================================
export 'dart:developer' show log;

// ============================================================================
// CORE CONSTANTS
// ============================================================================
export '../constants/app_assets.dart';
export '../constants/app_strings.dart';
export '../constants/app_colors.dart';
export '../constants/app_enums.dart';

// ============================================================================
// CORE THEME
// ============================================================================
export '../theme/app_text_style.dart';
export '../theme/app_theme.dart';

// ============================================================================
// CORE SERVICES
// ============================================================================
export '../services/service_locator.dart';
export '../bloc/bloc_observer.dart';

// ============================================================================
// CORE NAVIGATION
// ============================================================================
export '../navigation/routes.dart';
export '../navigation/app_router.dart';

// ============================================================================
// CORE WIDGETS
// ============================================================================
// Button Widgets
export '../widgets/app_primary_button.dart';
export '../widgets/app_text_button.dart';

// Input Widgets
export '../widgets/app_text_field.dart';
export '../widgets/app_password_field.dart';
export '../widgets/app_dropdown_form_field.dart';

// Auth Widgets
export '../widgets/auth_header.dart';
export '../widgets/auth_footer.dart';
export '../widgets/social_login_button.dart';
export '../widgets/social_login_icon.dart';

// Utility Widgets
export '../widgets/divider_with_text.dart';
