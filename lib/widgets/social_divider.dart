import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';

class SocialDivider extends StatelessWidget {
  final bool isRTL;

  const SocialDivider({super.key, required this.isRTL});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: AppColors.grayBorder)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            isRTL ? AppStrings.or : AppStrings.orEn,
            style: const TextStyle(color: AppColors.grayMedium, fontSize: 16),
          ),
        ),
        Expanded(child: Container(height: 1, color: AppColors.grayBorder)),
      ],
    );
  }
}
