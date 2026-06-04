import '../../../../../core/navigation/routes.dart';
import '../../../../../core/util/app_import.dart';
import '../../../../../core/validators/form_validators.dart';
import '../../../../../core/widgets/app_password_field.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../../../core/widgets/auth_header.dart';
import '../../../../../core/widgets/divider_with_text.dart';
import '../../../../../core/widgets/social_login_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  void _onSignIn() {
    if (_formKey.currentState!.validate()) {
      log('Login attempted');
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
                  title: AppStrings.welcomeBack,
                  subtitle: AppStrings.pleaseSignIn,
                  showIcon: true,
                  iconSize: 48,
                ),
                AppTextFormField(
                  label: AppStrings.emailAddress,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: FormValidators.email,
                ),
                const SizedBox(height: 16),
                AppPasswordField(
                  label: AppStrings.password,
                  controller: _passwordController,

                  validator: FormValidators.password,
                ),
                const SizedBox(height: 8),
                _buildForgotPasswordLink(),
                const SizedBox(height: 16),
                _buildSubmitButton(),
                const SizedBox(height: 24),
                DividerWithText(text: AppStrings.orSignInWith),
                const SizedBox(height: 24),
                SocialLoginButton(
                  type: SocialLoginType.google,
                  onPressed: () => log('Google login'),
                ),
                const SizedBox(height: 12),
                SocialLoginButton(
                  type: SocialLoginType.facebook,
                  onPressed: () => log('Facebook login'),
                ),
                const SizedBox(height: 12),
                SocialLoginButton(
                  type: SocialLoginType.apple,
                  onPressed: () => log('Apple login'),
                ),
                const SizedBox(height: 32),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForgotPasswordLink() {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(context, Routes.forgotPassword),
        child: Text(
          AppStrings.forgotPasswordQ,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w500,
            fontSize: 12,
            color: Color(0xFF00875A),
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      height: 56,
      width: double.infinity,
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
        onPressed: _onSignIn,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF006B47),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: const Text(
          AppStrings.signIn,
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppStrings.dontHaveAccount,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: Color(0xFF3E4942),
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, Routes.register),
          child: Text(
            AppStrings.signUp,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: Color(0xFF00875A),
            ),
          ),
        ),
      ],
    );
  }
}
