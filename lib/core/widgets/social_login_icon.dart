/// Social login icon widget.
/// Displays SVG icon for Google, Facebook, Apple login.
library;

import '../../core/util/app_import.dart';

enum SocialLoginIconType {
  google,
  facebook,
  apple,
}

class SocialLoginIcon extends StatelessWidget {
  const SocialLoginIcon({
    super.key,
    required this.type,
    this.size = 20,
  });

  final SocialLoginIconType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    final iconPath = _getIconPath();

    return SvgPicture.asset(
      iconPath,
      width: size,
      height: size,
    );
  }

  String _getIconPath() {
    switch (type) {
      case SocialLoginIconType.google:
        return AppIcons.google;
      case SocialLoginIconType.facebook:
        return AppIcons.facebook;
      case SocialLoginIconType.apple:
        return AppIcons.apple;
    }
  }
}
