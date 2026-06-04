/// Home header widget with app title and profile button.
/// Displays "Dokani" title and profile avatar.
library;

import '../../../../core/util/app_import.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: false,
      title: Text(AppStrings.appName, style: AppTextStyles.boldPrimary24),
      backgroundColor: AppColors.white,
      elevation: 0,
    );
  }
}
