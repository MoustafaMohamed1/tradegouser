import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/sub_category_model.dart';

class SubCategoryCard extends StatelessWidget {
  final SubCategoryModel subCategory;
  final bool isRTL;
  final VoidCallback onTap;

  const SubCategoryCard({
    super.key,
    required this.subCategory,
    required this.isRTL,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(35),
              ),
              child: Center(
                child: Text(
                  subCategory.icon,
                  style: const TextStyle(fontSize: 35),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              subCategory.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              subCategory.description,
              style: TextStyle(fontSize: 11, color: AppColors.grayMedium),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                isRTL
                    ? '${subCategory.itemCount} منتج'
                    : '${subCategory.itemCount} products',
                style: TextStyle(fontSize: 10, color: AppColors.primaryOrange),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
