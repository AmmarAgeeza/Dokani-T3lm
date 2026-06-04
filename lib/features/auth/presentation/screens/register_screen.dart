import '../../../../../core/util/app_import.dart';
import '../../../../../core/validators/form_validators.dart';
import '../../../../../core/widgets/app_password_field.dart';
import '../../../../../core/widgets/app_text_field.dart';
import '../../../../../core/widgets/auth_header.dart';
import '../../../../../core/widgets/divider_with_text.dart';
import '../../../../../core/widgets/social_login_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();


  final _formKey = GlobalKey<FormState>();



  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
                title: AppStrings.createAccount,
                subtitle: AppStrings.pleaseSignUp,
                showIcon: true,
                iconSize: 48,
              ),
              AppTextFormField(
                label: AppStrings.fullName,
                controller: _nameController,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                validator: FormValidators.name,
              ),
              const SizedBox(height: 16),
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
              const SizedBox(height: 16),
              AppPasswordField(
                label: AppStrings.confirmPassword,
                controller: _confirmPasswordController,
                validator: (value) => FormValidators.confirmPassword(
                  value,
                  _passwordController.text,
                ),
              ),
              const SizedBox(height: 24),
              _buildSubmitButton(),
              const SizedBox(height: 24),
              DividerWithText(text: AppStrings.orSignUpWith),
              const SizedBox(height: 24),
              SocialLoginButton(
                type: SocialLoginType.google,
                onPressed: () => log('Google signup'),
              ),
              const SizedBox(height: 12),
              SocialLoginButton(
                type: SocialLoginType.facebook,
                onPressed: () => log('Facebook signup'),
              ),
              const SizedBox(height: 12),
              SocialLoginButton(
                type: SocialLoginType.apple,
                onPressed: () => log('Apple signup'),
              ),
              const SizedBox(height: 32),
              _buildFooter(),
            ],
          ),
        ),
      ),
    ));
  }

  void _onRegister() {
    if (_formKey.currentState!.validate()) {
      log('Registration attempted');
    }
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
        onPressed: _onRegister,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF006B47),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: const Text(
          AppStrings.signUp,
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
          AppStrings.alreadyHaveAccount,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: Color(0xFF3E4942),
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Text(
            AppStrings.logIn,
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
