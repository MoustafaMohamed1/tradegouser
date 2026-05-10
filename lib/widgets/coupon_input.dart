import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradegouser/provider/cart_provider.dart';
import '../core/constants/app_colors.dart';

class CouponInput extends StatefulWidget {
  final bool isRTL;

  const CouponInput({super.key, required this.isRTL});

  @override
  State<CouponInput> createState() => _CouponInputState();
}

class _CouponInputState extends State<CouponInput> {
  final TextEditingController _controller = TextEditingController();
  bool _isApplied = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  enabled: cart.appliedCoupon.isEmpty,
                  decoration: InputDecoration(
                    hintText: widget.isRTL
                        ? 'أدخل كود الخصم'
                        : 'Enter coupon code',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              if (cart.appliedCoupon.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    cart.removeCoupon();
                    _controller.clear();
                    setState(() => _isApplied = false);
                  },
                  child: Text(
                    widget.isRTL ? 'إزالة' : 'Remove',
                    style: TextStyle(color: Colors.red.shade400),
                  ),
                )
              else
                ElevatedButton(
                  onPressed: () {
                    if (cart.applyCoupon(_controller.text)) {
                      setState(() => _isApplied = true);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            widget.isRTL
                                ? 'تم تطبيق الكود بنجاح'
                                : 'Coupon applied successfully',
                          ),
                          backgroundColor: Colors.green,
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            widget.isRTL ? 'كود غير صالح' : 'Invalid coupon',
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(widget.isRTL ? 'تطبيق' : 'Apply'),
                ),
            ],
          ),
        );
      },
    );
  }
}
