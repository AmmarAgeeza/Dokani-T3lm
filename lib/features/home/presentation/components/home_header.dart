/// Home header widget with app title and profile button.
/// Displays "Dokani" title and profile avatar.
library;

import '../../../../core/util/app_import.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;
  final bool showNotification;

  const HomeHeader({
    super.key,
    this.onProfileTap,
    this.onNotificationTap,
    this.showNotification = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(AppStrings.appName, style: AppTextStyles.boldPrimary24),
        ],
      ),
    );
  }
}
