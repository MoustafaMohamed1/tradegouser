import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';

enum LoginType { phone, email }

class SegmentedToggle extends StatelessWidget {
  final LoginType selectedType;
  final ValueChanged<LoginType> onChanged;
  final bool isRTL;

  const SegmentedToggle({
    super.key,
    required this.selectedType,
    required this.onChanged,
    required this.isRTL,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      decoration: BoxDecoration(
        color: AppColors.grayBackground,
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(6),
      child: Row(
        children: [
          Expanded(
            child: _buildToggleOption(
              text: isRTL ? AppStrings.phoneNumber : AppStrings.phoneNumberEn,
              icon: Icons.phone_outlined,
              isActive: selectedType == LoginType.phone,
              onTap: () => onChanged(LoginType.phone),
            ),
          ),
          Expanded(
            child: _buildToggleOption(
              text: isRTL ? AppStrings.email : AppStrings.emailEn,
              icon: Icons.email_outlined,
              isActive: selectedType == LoginType.email,
              onTap: () => onChanged(LoginType.email),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleOption({
    required String text,
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryOrange : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: AppColors.primaryOrange.withOpacity(0.12),
                    blurRadius: 10,
                  ),
                ]
              : null,
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    color: isActive ? Colors.white : AppColors.grayBluish,
                    size: 20,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    text,
                    style: TextStyle(
                      color: isActive ? Colors.white : AppColors.grayBluish,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
