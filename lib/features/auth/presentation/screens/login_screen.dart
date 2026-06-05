import '../../../../../core/util/app_import.dart';
import '../../../../../core/validators/form_validators.dart';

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
      Navigator.pushReplacementNamed(context, Routes.base);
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
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () =>
                        Navigator.pushNamed(context, Routes.forgotPassword),
                    child: Text(
                      AppStrings.forgotPasswordQ,
                      style: AppTextStyles.mediumPrimary12,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                AppPrimaryButton(text: AppStrings.signIn, onPressed: _onSignIn),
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
                AuthFooter(
                  prefixText: AppStrings.dontHaveAccount,
                  actionText: AppStrings.signUp,
                  onActionTap: () =>
                      Navigator.pushNamed(context, Routes.register),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
