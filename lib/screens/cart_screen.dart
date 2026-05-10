import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradegouser/provider/cart_provider.dart';
import '../core/constants/app_colors.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/coupon_input.dart';
import '../widgets/order_summary.dart';
import '../widgets/home/bottom_nav_bar.dart';
import 'shipping_screen.dart';

class CartScreen extends StatefulWidget {
  final bool isRTL;

  const CartScreen({super.key, required this.isRTL});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            widget.isRTL ? Icons.arrow_forward : Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.isRTL ? 'سلة التسوق' : 'Shopping Cart',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (!cart.hasItems) {
            return _buildEmptyCart();
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    return CartItemCard(
                      item: cart.items[index],
                      isRTL: widget.isRTL,
                      onQuantityChanged: (newQuantity) {
                        cart.updateQuantity(cart.items[index].id, newQuantity);
                      },
                      onRemove: () {
                        cart.removeItem(cart.items[index].id);
                      },
                    );
                  },
                ),
              ),
              CouponInput(isRTL: widget.isRTL),
              const SizedBox(height: 8),
              OrderSummary(isRTL: widget.isRTL),
              const SizedBox(height: 16),
              _buildCheckoutButton(cart),
              const SizedBox(height: 80),
            ],
          );
        },
      ),
      bottomNavigationBar: BottomNavBar(
        selectedItem: NavItem.cart,
        onItemTapped: (item) {},
        cartItemCount: 0,
        isRTL: widget.isRTL,
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 100,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            widget.isRTL ? 'سلة التسوق فارغة' : 'Cart is empty',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.isRTL
                ? 'أضف بعض المنتجات إلى سلة التسوق الخاصة بك'
                : 'Add some items to your cart',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryOrange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            child: Text(widget.isRTL ? 'مواصلة التسوق' : 'Continue Shopping'),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton(CartProvider cart) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ShippingScreen(isRTL: widget.isRTL),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryOrange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            widget.isRTL
                ? 'إتمام الشراء (${cart.total.toStringAsFixed(2)} ر.س)'
                : 'Checkout (${cart.total.toStringAsFixed(2)} SAR)',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
