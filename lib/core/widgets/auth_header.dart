/// Auth header widget with back button and optional icon.
/// Standard header for authentication screens.
library;

import 'package:flutter/material.dart';
import '../../../core/util/app_import.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    this.title,
    this.subtitle,
    this.showBackButton = true,
    this.showIcon = false,
    this.iconSize = 48,
    this.onBackPressed,
  });

  final String? title;
  final String? subtitle;
  final bool showBackButton;
  final bool showIcon;
  final double iconSize;
  final VoidCallback? onBackPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showBackButton)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: onBackPressed ?? () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8F9FA),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 16,
                    color: Color(0xFF191C1D),
                  ),
                ),
              ),
            ),
          ),
        if (showIcon)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Center(
              child: Container(
                width: iconSize,
                height: iconSize,
                decoration: BoxDecoration(
                  color: const Color(0xFF00875A).withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_outline,
                  size: iconSize * 0.42,
                  color: const Color(0xFF00875A),
                ),
              ),
            ),
          ),
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              title!,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w600,
                fontSize: 28,
                height: 36 / 28,
                letterSpacing: -0.7,
                color: Color(0xFF191C1D),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 32),
            child: Text(
              subtitle!,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w400,
                fontSize: 16,
                height: 24 / 16,
                letterSpacing: 0.5,
                color: Color(0xFF3E4942),
              ),
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}
