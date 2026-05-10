import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../screens/all_categories_screen.dart';
import 'category_item.dart';

class CategoriesGrid extends StatelessWidget {
  final bool isRTL;

  const CategoriesGrid({super.key, required this.isRTL});

  @override
  Widget build(BuildContext context) {
    final categories = isRTL
        ? [
            'بقالة',
            'مطاعم',
            'صيدلية',
            'إلكترونيات',
            'أزياء',
            'منزل',
            'رياضة',
            'جمال',
          ]
        : [
            'Grocery',
            'Restaurants',
            'Pharmacy',
            'Electronics',
            'Fashion',
            'Home',
            'Sports',
            'Beauty',
          ];

    final icons = ['🛒', '🍔', '💊', '📱', '👕', '🏠', '⚽', '💄'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isRTL ? AppStrings.categories : AppStrings.categoriesEn,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AllCategoriesScreen(isRTL: isRTL),
                    ),
                  );
                },
                child: Text(
                  isRTL ? AppStrings.viewAll : AppStrings.viewAllEn,
                  style: const TextStyle(
                    color: AppColors.primaryOrange,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            childAspectRatio: 0.85,
            crossAxisSpacing: 12,
            mainAxisSpacing: 16,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return CategoryItem(
              name: categories[index],
              iconEmoji: icons[index],
              onTap: () {}, // على Tap يتم التعامل معه داخل CategoryItem
            );
          },
        ),
      ],
    );
  }
}
