/// Forgot password screen for password reset.
library;

import '../../../../../core/util/app_import.dart';
import '../../../../../core/validators/form_validators.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../../../core/widgets/auth_header.dart';
import '../../../../../core/widgets/app_primary_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _onSendResetLink() {
    if (_formKey.currentState!.validate()) {}
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),
                AuthHeader(
                  title: AppStrings.forgotPassword,
                  subtitle: AppStrings.enterEmailReset,
                  showIcon: true,
                  iconSize: 96,
                ),
                AppTextFormField(
                  label: AppStrings.emailAddress,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  validator: FormValidators.email,
                  onSubmitted: (_) => _onSendResetLink(),
                  height: 60,
                ),
                const SizedBox(height: 24),
                _buildSubmitButton(),
                const SizedBox(height: 32),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return AppPrimaryButton(
      text: AppStrings.sendResetLink,
      onPressed: _onSendResetLink,
    );
  }

  Widget _buildFooter() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Text(AppStrings.backToLogin, style: AppTextStyles.mediumPrimary14),
    );
  }
}
