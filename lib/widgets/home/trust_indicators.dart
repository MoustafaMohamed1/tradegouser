import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

class TrustIndicators extends StatelessWidget {
  final bool isRTL;

  const TrustIndicators({super.key, required this.isRTL});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildIndicator(
          icon: Icons.shield,
          iconColor: Colors.green,
          text: isRTL
              ? AppStrings.verifiedSellers
              : AppStrings.verifiedSellersEn,
        ),
        _buildIndicator(
          icon: Icons.flash_on,
          iconColor: AppColors.primaryOrange,
          text: isRTL ? AppStrings.fastSupport : AppStrings.fastSupportEn,
        ),
        _buildIndicator(
          icon: Icons.people,
          iconColor: Colors.blue,
          text: isRTL ? AppStrings.ordersCount : AppStrings.ordersCountEn,
        ),
      ],
    );
  }

  Widget _buildIndicator({
    required IconData icon,
    required Color iconColor,
    required String text,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        const SizedBox(height: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 11, color: AppColors.grayDark),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
