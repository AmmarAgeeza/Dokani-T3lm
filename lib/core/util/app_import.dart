/// Central import barrel for the application.
/// All common imports are centralized here to avoid repetitive imports across files.
library;

// Flutter
export 'package:flutter/material.dart';
export 'package:flutter/widgets.dart';

// State Management
export 'package:flutter_bloc/flutter_bloc.dart';

// Utilities
export 'package:equatable/equatable.dart';
export 'package:get_it/get_it.dart';
export 'package:flutter_svg/flutter_svg.dart';
// dartz - selectively export to avoid conflicts with Flutter's State
export 'package:dartz/dartz.dart' show Either, Left, Right;

// Logging
export 'dart:developer' show log;

// Core Constants
export '../constants/app_assets.dart';
export '../constants/app_strings.dart';
export '../constants/app_colors.dart';
export '../constants/app_enums.dart';

// Core Theme
export '../theme/app_text_style.dart';
export '../theme/app_theme.dart';

// Core Services
export '../services/service_locator.dart';
export '../bloc/bloc_observer.dart';
