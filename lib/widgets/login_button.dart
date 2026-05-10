import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';

class LoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isRTL;

  const LoginButton({super.key, required this.onPressed, required this.isRTL});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 68,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryOrange,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          shadowColor: AppColors.primaryOrange.withOpacity(0.3),
        ),
        child: Text(
          isRTL ? AppStrings.login : AppStrings.loginEn,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
