import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradegouser/provider/cart_provider.dart';
import '../core/constants/app_colors.dart';
import 'order_success_screen.dart';

class OrderReviewScreen extends StatelessWidget {
  final bool isRTL;
  final String paymentMethod;

  const OrderReviewScreen({
    super.key,
    required this.isRTL,
    required this.paymentMethod,
  });

  String getPaymentMethodName() {
    switch (paymentMethod) {
      case 'card':
        return isRTL ? 'بطاقة ائتمان' : 'Credit Card';
      case 'apple':
        return 'Apple Pay';
      case 'mada':
        return isRTL ? 'مدى' : 'Mada';
      case 'cash':
        return isRTL ? 'الدفع عند الاستلام' : 'Cash on Delivery';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            isRTL ? Icons.arrow_forward : Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isRTL ? 'مراجعة الطلب' : 'Order Review',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Order Items
                      Text(
                        isRTL ? 'المنتجات' : 'Items',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...cart.items.map((item) => _buildOrderItem(item)),

                      const SizedBox(height: 24),

                      // Delivery Address
                      _buildInfoCard(
                        title: isRTL ? 'عنوان التوصيل' : 'Delivery Address',
                        content: isRTL
                            ? 'شارع الملك فهد، حي الملقا، الرياض'
                            : 'King Fahd Street, Al Malqa, Riyadh',
                        icon: Icons.location_on,
                      ),

                      const SizedBox(height: 16),

                      // Payment Method
                      _buildInfoCard(
                        title: isRTL ? 'طريقة الدفع' : 'Payment Method',
                        content: getPaymentMethodName(),
                        icon: Icons.payment,
                      ),

                      const SizedBox(height: 24),

                      // Invoice Summary
                      Text(
                        isRTL ? 'ملخص الفاتورة' : 'Invoice Summary',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildInvoiceRow(
                        isRTL ? 'المجموع الفرعي' : 'Subtotal',
                        '${cart.subtotal.toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
                      ),
                      _buildInvoiceRow(
                        isRTL ? 'رسوم التوصيل' : 'Delivery Fee',
                        '${cart.deliveryFee.toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
                      ),
                      if (cart.discount > 0)
                        _buildInvoiceRow(
                          isRTL ? 'الخصم' : 'Discount',
                          '-${cart.discount.toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
                          isDiscount: true,
                        ),
                      _buildInvoiceRow(
                        isRTL ? 'الضريبة (15%)' : 'Tax (15%)',
                        '${cart.tax.toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
                      ),
                      const Divider(height: 24, thickness: 1),
                      _buildInvoiceRow(
                        isRTL ? 'الإجمالي النهائي' : 'Total Amount',
                        '${cart.total.toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
                        isTotal: true,
                      ),
                    ],
                  ),
                ),
              ),

              _buildConfirmButton(context, cart),
            ],
          );
        },
      ),
    );
  }

  Widget _buildOrderItem(item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.shopping_bag, color: Colors.grey),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('${isRTL ? 'الكمية' : 'Qty'}: ${item.quantity}'),
              ],
            ),
          ),
          Text(
            '${(double.parse(item.price) * item.quantity).toStringAsFixed(2)} ${isRTL ? 'ر.س' : 'SAR'}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String content,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primaryOrange),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceRow(
    String label,
    String value, {
    bool isDiscount = false,
    bool isTotal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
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
      ),
    );
  }

  Widget _buildConfirmButton(BuildContext context, CartProvider cart) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            // Show loading indicator
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(color: AppColors.primaryOrange),
                      const SizedBox(height: 16),
                      Text(
                        isRTL
                            ? 'جاري معالجة الدفع...'
                            : 'Processing payment...',
                      ),
                    ],
                  ),
                ),
              ),
            );

            // Simulate payment processing
            Future.delayed(const Duration(seconds: 2), () {
              Navigator.pop(context); // Close loading dialog

              // Clear cart and navigate to success screen
              cart.clearCart();

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderSuccessScreen(
                    isRTL: isRTL,
                    orderNumber: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
                  ),
                ),
              );
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryOrange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            isRTL ? 'تأكيد الطلب' : 'Confirm Order',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
