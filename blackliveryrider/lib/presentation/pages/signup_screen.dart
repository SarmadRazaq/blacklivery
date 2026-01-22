import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_input_field.dart';
import '../widgets/social_login_buttons.dart';
import '../widgets/auth_tab_switcher.dart';
import '../widgets/map_preview.dart';
import 'otp_verification_screen.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  int _selectedTab = 0; // 0 = Phone Number, 1 = Email Address
  
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onContinue() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpVerificationScreen(
          phoneNumber: _selectedTab == 0 ? '+234 702 2345 678' : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPri,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                
                // Title
                Text(
                  'Sign Up',
                  style: AppTextStyles.heading2,
                ),
                
                const SizedBox(height: 20),
                
                // Map Preview
                const MapPreview(),
                
                const SizedBox(height: 24),
                
                // Tab Switcher
                AuthTabSwitcher(
                  selectedIndex: _selectedTab,
                  tabs: const ['Phone Number', 'Email Address'],
                  onTabChanged: (index) {
                    setState(() {
                      _selectedTab = index;
                    });
                  },
                ),
                
                const SizedBox(height: 24),
                
                // Form Fields
                if (_selectedTab == 0) ...[
                  // Phone Number Tab
                  CustomInputField.phone(
                    controller: _phoneController,
                    hintText: '415 555 1234',
                    countryCode: '+1',
                    countryFlag: '🇺🇸',
                  ),
                ] else ...[
                  // Email Address Tab
                  CustomInputField.email(
                    controller: _emailController,
                    hintText: 'Email Address',
                  ),
                  const SizedBox(height: 16),
                  CustomInputField.password(
                    controller: _passwordController,
                    hintText: 'Create a Password',
                  ),
                  const SizedBox(height: 16),
                  CustomInputField.password(
                    controller: _confirmPasswordController,
                    hintText: 'Confirm Password',
                  ),
                ],
                
                const SizedBox(height: 16),
                
                // Already have an account? Login
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: AppTextStyles.bodySmall,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Login',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Continue Button
                CustomButton.main(
                  text: 'Continue',
                  onTap: _onContinue,
                ),
                
                const SizedBox(height: 24),
                
                // Or continue with
                Row(
                  children: [
                    const Expanded(
                      child: Divider(color: AppColors.divider, thickness: 1),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Or continue with',
                        style: AppTextStyles.caption,
                      ),
                    ),
                    const Expanded(
                      child: Divider(color: AppColors.divider, thickness: 1),
                    ),
                  ],
                ),
                
                const SizedBox(height: 20),
                
                // Social Login Buttons
                const SocialLoginButtons(),
                
                const SizedBox(height: 20),
                
                // Terms and Privacy
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: AppTextStyles.caption,
                    children: [
                      const TextSpan(text: 'By signing up you agree to our\n'),
                      TextSpan(
                        text: 'Terms and conditions',
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      const TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Privacy policy',
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
