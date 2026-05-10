import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradegouser/provider/cart_provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../screens/product_details_screen.dart';

class ProductCard extends StatelessWidget {
  final String id;
  final String name;
  final String price;
  final double rating;
  final String deliveryTime;
  final String? badgeText;
  final Color? badgeColor;

  const ProductCard({
    super.key,
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.deliveryTime,
    this.badgeText,
    this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;
    final storeName = isRTL ? 'متجر' : 'Store';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(
              isRTL: isRTL,
              productId: id,
              productName: name,
              productPrice: price,
              productRating: rating,
              productStore: storeName,
              productImage: '',
              productBadge: badgeText,
              deliveryTime: deliveryTime,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          children: [
            // Product Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Container(
                height: 65,
                width: double.infinity,
                color: AppColors.extraLightOrange,
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        Icons.shopping_bag,
                        size: 22,
                        color: AppColors.primaryOrange.withOpacity(0.4),
                      ),
                    ),

                    if (badgeText != null)
                      Positioned(
                        top: 3,
                        left: 3,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 3,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: badgeColor ?? Colors.green,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Text(
                            badgeText!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 6,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // CONTENT
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 1),

                    // Rating + Price
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 7),

                        const SizedBox(width: 1),

                        Text(
                          rating.toString(),
                          style: const TextStyle(
                            fontSize: 7,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const Spacer(),

                        Flexible(
                          child: Text(
                            '$price ${isRTL ? AppStrings.sar : AppStrings.sarEn}',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 7,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryOrange,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 1),

                    // Delivery Time
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 6,
                          color: AppColors.grayMedium,
                        ),

                        const SizedBox(width: 1),

                        Expanded(
                          child: Text(
                            '$deliveryTime ${isRTL ? AppStrings.min : AppStrings.minEn}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 6,
                              color: AppColors.grayMedium,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Add Button
                    SizedBox(
                      width: double.infinity,
                      height: 18,
                      child: ElevatedButton(
                        onPressed: () {
                          final cartProvider = Provider.of<CartProvider>(
                            context,
                            listen: false,
                          );

                          cartProvider.addItem(
                            CartItem(
                              id: id,
                              name: name,
                              price: price,
                              image: '',
                              storeName: storeName,
                            ),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isRTL ? 'تمت الإضافة' : 'Added',
                                style: const TextStyle(fontSize: 10),
                              ),
                              duration: const Duration(milliseconds: 600),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryOrange,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 18),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        child: Text(
                          isRTL ? 'أضف' : 'Add',
                          style: const TextStyle(
                            fontSize: 7,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
