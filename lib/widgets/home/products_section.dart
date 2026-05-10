import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import 'product_card.dart';

class ProductModel {
  final String id;
  final String name;
  final String price;
  final double rating;
  final String deliveryTime;
  final String? badgeText;
  final Color? badgeColor;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.deliveryTime,
    this.badgeText,
    this.badgeColor,
  });
}

class ProductsSection extends StatelessWidget {
  final String title;
  final bool isRTL;
  final VoidCallback onViewAll;

  const ProductsSection({
    super.key,
    required this.title,
    required this.isRTL,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    final List<ProductModel> products = [
      ProductModel(
        id: '1',
        name: isRTL ? 'شاورما' : 'Shawarma',
        price: '25',
        rating: 4.5,
        deliveryTime: '25-35',
        badgeText: isRTL ? 'خصم' : 'Sale',
        badgeColor: Colors.red,
      ),
      ProductModel(
        id: '2',
        name: isRTL ? 'بيتزا' : 'Pizza',
        price: '45',
        rating: 4.8,
        deliveryTime: '30-45',
      ),
      ProductModel(
        id: '3',
        name: isRTL ? 'برجر' : 'Burger',
        price: '30',
        rating: 4.6,
        deliveryTime: '20-30',
      ),
      ProductModel(
        id: '4',
        name: isRTL ? 'عصير' : 'Juice',
        price: '15',
        rating: 4.3,
        deliveryTime: '10-15',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: onViewAll,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 0,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  isRTL ? AppStrings.viewAll : AppStrings.viewAllEn,
                  style: const TextStyle(
                    color: AppColors.primaryOrange,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 125, // تم التخفيض من 145 إلى 125
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return Container(
                width: 100, // تم التخفيض من 110 إلى 100
                margin: const EdgeInsets.symmetric(horizontal: 4),
                child: ProductCard(
                  id: product.id,
                  name: product.name,
                  price: product.price,
                  rating: product.rating,
                  deliveryTime: product.deliveryTime,
                  badgeText: product.badgeText,
                  badgeColor: product.badgeColor,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
