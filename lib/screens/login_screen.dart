import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tradegouser/screens/home_screen.dart';
import 'package:tradegouser/screens/sign_up_screen.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../widgets/language_switch_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/segmented_toggle.dart';
import '../widgets/login_button.dart';
import '../widgets/social_divider.dart';
import '../widgets/demo_account_card.dart';

// استيراد LoginType من الـ widget
import '../widgets/segmented_toggle.dart' show LoginType;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isRTL = true;
  LoginType _loginType = LoginType.phone;
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _updateDirection();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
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

  void _handleLogin() {
    // بعد نجاح تسجيل الدخول
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen(isRTL: _isRTL)),
    );
  }

  void _handleDemoLogin() {
    // للدخول التجريبي
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen(isRTL: _isRTL)),
    );
  }

  void _handleSignUp() {
    // الانتقال إلى صفحة التسجيل
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SignupScreen(isRTL: _isRTL)),
    ).then((_) {
      // عند العودة من صفحة التسجيل، تحديث اتجاه اللغة إذا تغير
      if (mounted) {
        _updateDirection();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: _isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                LanguageSwitchButton(onPressed: _toggleLanguage, isRTL: _isRTL),
                const SizedBox(height: 40),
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
            _isRTL ? AppStrings.welcome : AppStrings.welcomeEn,
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBlue,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          // Subtitle
          Text(
            _isRTL ? AppStrings.loginSubtitle : AppStrings.loginSubtitleEn,
            style: const TextStyle(fontSize: 18, color: AppColors.grayMedium),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Segmented Toggle
          SegmentedToggle(
            selectedType: _loginType,
            onChanged: (type) {
              setState(() {
                _loginType = type;
              });
            },
            isRTL: _isRTL,
          ),
          const SizedBox(height: 32),

          // Phone/Email Field
          CustomTextField(
            label: _isRTL
                ? (_loginType == LoginType.phone
                      ? AppStrings.phoneNumber
                      : AppStrings.email)
                : (_loginType == LoginType.phone
                      ? AppStrings.phoneNumberEn
                      : AppStrings.emailEn),
            hint: _loginType == LoginType.phone
                ? (_isRTL ? AppStrings.phoneHint : '05xxxxxxxx')
                : (_isRTL ? 'example@email.com' : 'example@email.com'),
            prefixIcon: _loginType == LoginType.phone
                ? Icons.phone_outlined
                : Icons.email_outlined,
            keyboardType: _loginType == LoginType.phone
                ? TextInputType.phone
                : TextInputType.emailAddress,
            controller: _phoneController,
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
          const SizedBox(height: 12),

          // Forgot Password
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                // TODO: Handle forgot password
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                _isRTL
                    ? AppStrings.forgotPassword
                    : AppStrings.forgotPasswordEn,
                style: const TextStyle(
                  color: AppColors.darkBlue,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Login Button
          LoginButton(onPressed: _handleLogin, isRTL: _isRTL),
          const SizedBox(height: 28),

          // Sign Up Row
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _isRTL ? AppStrings.noAccount : AppStrings.noAccountEn,
                  style: const TextStyle(
                    color: AppColors.grayDark,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: _handleSignUp,
                  child: Text(
                    _isRTL ? AppStrings.signUp : AppStrings.signUpEn,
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
          const SizedBox(height: 32),

          // Demo Account Card
          DemoAccountCard(onPressed: _handleDemoLogin, isRTL: _isRTL),
        ],
      ),
    );
  }
}
