import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../widgets/language_switch_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/login_button.dart';
import '../widgets/social_divider.dart';

class SignupScreen extends StatefulWidget {
  final bool isRTL;

  const SignupScreen({super.key, required this.isRTL});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  late bool _isRTL;
  bool _agreeToTerms = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    _isRTL = widget.isRTL;
    _updateDirection();
  }

  void _updateDirection() {
    if (_isRTL) {
      SystemChannels.textInput.invokeMethod('TextInput.setDirection', 'rtl');
    } else {
      SystemChannels.textInput.invokeMethod('TextInput.setDirection', 'ltr');
    }
  }

  void _toggleLanguage() {
    setState(() {
      _isRTL = !_isRTL;
      _updateDirection();
    });
  }

  void _handleSignup() {
    // Handle signup logic here
    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isRTL
                ? 'يرجى الموافقة على الشروط والأحكام'
                : 'Please agree to the terms and conditions',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isRTL ? 'جاري إنشاء الحساب...' : 'Creating account...'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _handleLogin() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: _isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              _isRTL ? Icons.arrow_forward : Icons.arrow_back,
              color: AppColors.darkBlue,
              size: 28,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            _isRTL ? 'إنشاء حساب' : 'Sign Up',
            style: const TextStyle(
              color: AppColors.darkBlue,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                LanguageSwitchButton(onPressed: _toggleLanguage, isRTL: _isRTL),
                const SizedBox(height: 20),
                _buildWhiteCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWhiteCard() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title
          Text(
            _isRTL ? 'إنشاء حساب جديد' : 'Create New Account',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBlue,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          // Subtitle
          Text(
            _isRTL
                ? 'قم بإنشاء حساب للاستمتاع بجميع المميزات'
                : 'Create an account to enjoy all features',
            style: const TextStyle(fontSize: 16, color: AppColors.grayMedium),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Full Name Field
          CustomTextField(
            label: _isRTL ? 'الاسم الكامل' : 'Full Name',
            hint: _isRTL ? 'أدخل اسمك الكامل' : 'Enter your full name',
            prefixIcon: Icons.person_outline,
            controller: _nameController,
          ),
          const SizedBox(height: 22),

          // Phone Field
          CustomTextField(
            label: _isRTL ? AppStrings.phoneNumber : AppStrings.phoneNumberEn,
            hint: _isRTL ? AppStrings.phoneHint : '05xxxxxxxx',
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            controller: _phoneController,
          ),
          const SizedBox(height: 22),

          // Email Field
          CustomTextField(
            label: _isRTL ? AppStrings.email : AppStrings.emailEn,
            hint: _isRTL ? 'example@email.com' : 'example@email.com',
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            controller: _emailController,
          ),
          const SizedBox(height: 22),

          // Password Field
          CustomTextField(
            label: _isRTL ? AppStrings.password : AppStrings.passwordEn,
            hint: _isRTL ? AppStrings.passwordHint : '••••••••',
            prefixIcon: Icons.lock_outline,
            obscureText: true,
            controller: _passwordController,
          ),
          const SizedBox(height: 22),

          // Confirm Password Field
          CustomTextField(
            label: _isRTL ? 'تأكيد كلمة المرور' : 'Confirm Password',
            hint: _isRTL ? AppStrings.passwordHint : '••••••••',
            prefixIcon: Icons.lock_outline,
            obscureText: true,
            controller: _confirmPasswordController,
          ),
          const SizedBox(height: 20),

          // Terms and Conditions Checkbox
          Row(
            children: [
              Checkbox(
                value: _agreeToTerms,
                onChanged: (value) {
                  setState(() {
                    _agreeToTerms = value ?? false;
                  });
                },
                activeColor: AppColors.primaryOrange,
                checkColor: Colors.white,
                side: const BorderSide(color: AppColors.grayBorder),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _agreeToTerms = !_agreeToTerms;
                    });
                  },
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 14),
                      children: [
                        TextSpan(
                          text: _isRTL ? 'أوافق على ' : 'I agree to the ',
                          style: const TextStyle(color: AppColors.grayDark),
                        ),
                        TextSpan(
                          text: _isRTL
                              ? 'الشروط والأحكام'
                              : 'Terms and Conditions',
                          style: TextStyle(
                            color: AppColors.darkBlue,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Sign Up Button
          LoginButton(onPressed: _handleSignup, isRTL: _isRTL),
          const SizedBox(height: 28),

          // Login Row
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _isRTL ? 'لديك حساب بالفعل؟' : 'Already have an account?',
                  style: const TextStyle(
                    color: AppColors.grayDark,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: _handleLogin,
                  child: Text(
                    _isRTL ? 'تسجيل الدخول' : 'Login',
                    style: const TextStyle(
                      color: AppColors.darkBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Divider
          SocialDivider(isRTL: _isRTL),
          const SizedBox(height: 24),

          // Info Text
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.extraLightOrange,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.lightOrange),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: AppColors.primaryOrange,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _isRTL
                        ? 'بإنشاء حساب أنت توافق على معالجة بياناتك الشخصية وفقاً لسياسة الخصوصية'
                        : 'By creating an account, you agree to our Privacy Policy',
                    style: const TextStyle(
                      color: AppColors.grayDark,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
