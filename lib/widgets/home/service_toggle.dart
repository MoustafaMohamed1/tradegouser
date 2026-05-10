import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

enum ServiceType { products, services }

class ServiceToggle extends StatelessWidget {
  final ServiceType selectedType;
  final ValueChanged<ServiceType> onChanged;
  final bool isRTL;

  const ServiceToggle({
    super.key,
    required this.selectedType,
    required this.onChanged,
    required this.isRTL,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildToggleOption(
              text: isRTL ? AppStrings.products : AppStrings.productsEn,
              isActive: selectedType == ServiceType.products,
              onTap: () => onChanged(ServiceType.products),
            ),
          ),
          Expanded(
            child: _buildToggleOption(
              text: isRTL ? AppStrings.services : AppStrings.servicesEn,
              isActive: selectedType == ServiceType.services,
              onTap: () => onChanged(ServiceType.services),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleOption({
    required String text,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(26),
          border: isActive
              ? Border.all(color: Colors.grey.shade200)
              : Border.all(color: Colors.transparent),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isActive ? Colors.black : AppColors.grayMedium,
              fontSize: 16,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
