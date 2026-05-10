import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradegouser/provider/cart_provider.dart';
import '../core/constants/app_colors.dart';

class OrderSummary extends StatelessWidget {
  final bool isRTL;

  const OrderSummary({super.key, required this.isRTL});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              _buildRow(
                isRTL ? 'المجموع الفرعي' : 'Subtotal',
                '${cart.subtotal.toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
              ),
              const SizedBox(height: 8),
              _buildRow(
                isRTL ? 'رسوم التوصيل' : 'Delivery Fee',
                '${cart.deliveryFee.toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
              ),
              if (cart.discount > 0) ...[
                const SizedBox(height: 8),
                _buildRow(
                  isRTL ? 'الخصم' : 'Discount',
                  '-${cart.discount.toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
                  isDiscount: true,
                ),
              ],
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              _buildRow(
                isRTL ? 'الإجمالي' : 'Total',
                '${cart.total.toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
                isTotal: true,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRow(
    String label,
    String value, {
    bool isDiscount = false,
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isDiscount
                ? Colors.green
                : (isTotal ? AppColors.primaryOrange : Colors.black87),
          ),
        ),
      ],
    );
  }
}
