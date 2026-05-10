import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';

class DemoAccountCard extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isRTL;

  const DemoAccountCard({
    super.key,
    required this.onPressed,
    required this.isRTL,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.extraLightOrange,
        border: Border.all(color: AppColors.lightOrange, width: 1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            isRTL ? AppStrings.demoTitle : AppStrings.demoTitleEn,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBlue,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            isRTL ? AppStrings.demoDescription : AppStrings.demoDescriptionEn,
            style: const TextStyle(fontSize: 18, color: AppColors.grayDark),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 72,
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
                isRTL ? AppStrings.demoButton : AppStrings.demoButtonEn,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
