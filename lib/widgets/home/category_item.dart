import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../screens/category_products_screen.dart';

class CategoryItem extends StatelessWidget {
  final String name;
  final String iconEmoji;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.name,
    required this.iconEmoji,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryProductsScreen(
              isRTL: isRTL,
              categoryName: name,
              categoryIcon: iconEmoji,
            ),
          ),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(iconEmoji, style: const TextStyle(fontSize: 28)),
          ),
          const SizedBox(height: 6),
          Flexible(
            child: Text(
              name,
              style: TextStyle(fontSize: 11, color: AppColors.grayDark),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
