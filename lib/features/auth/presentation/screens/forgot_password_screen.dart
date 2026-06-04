/// Forgot password screen for password reset.
library;

import '../../../../../core/util/app_import.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../../../core/widgets/auth_header.dart';
import '../../../../../core/validators/form_validators.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  String? _emailError;

  void _validateEmail(String? value) {
    setState(() {
      _emailError = FormValidators.email(value);
    });
  }

  void _onSendResetLink() {
    // Clear previous error
    setState(() {
      _emailError = null;
    });

    // Validate email
    _validateEmail(_emailController.text);

    // If validation passes
    if (_emailError == null && _emailController.text.isNotEmpty) {
      // TODO: Implement password reset logic
      log('Password reset requested for: ${_emailController.text}');
    }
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
                errorText: _emailError,
                onChanged: _validateEmail,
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
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF006B47).withValues(alpha: 0.2),
            offset: const Offset(0, 4),
            blurRadius: 12,
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _onSendResetLink,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF006B47),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
        ),
        child: const Text(
          AppStrings.sendResetLink,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Text(
        AppStrings.backToLogin,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: Color(0xFF00875A),
        ),
      ),
    );
  }
}
