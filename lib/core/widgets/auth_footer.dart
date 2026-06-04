import '../util/app_import.dart';

class AuthFooter extends StatelessWidget {
  final String prefixText;
  final String actionText;
  final VoidCallback onActionTap;

  const AuthFooter({
    super.key,
    required this.prefixText,
    required this.actionText,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          prefixText,
          style: AppTextStyles.regularGrey14,
        ),
        GestureDetector(
          onTap: onActionTap,
          child: Text(
            actionText,
            style: AppTextStyles.mediumPrimary14,
          ),
        ),
      ],
    );
  }
}
