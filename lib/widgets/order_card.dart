import 'package:flutter/material.dart';
import 'package:tradegouser/screens/my_orders_screen.dart';
import '../core/constants/app_colors.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final bool isRTL;
  final VoidCallback onTrackOrder;
  final VoidCallback onCancelOrder;
  final VoidCallback onRateService;
  final VoidCallback onReorder;

  const OrderCard({
    super.key,
    required this.order,
    required this.isRTL,
    required this.onTrackOrder,
    required this.onCancelOrder,
    required this.onRateService,
    required this.onReorder,
  });

  Color getStatusColor() {
    switch (order.status) {
      case OrderStatus.pending:
        return Colors.blue;
      case OrderStatus.completed:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
      default:
        return AppColors.grayMedium;
    }
  }

  Color getStatusBackgroundColor() {
    switch (order.status) {
      case OrderStatus.pending:
        return Colors.blue.shade50;
      case OrderStatus.completed:
        return Colors.green.shade50;
      case OrderStatus.cancelled:
        return Colors.red.shade50;
      default:
        return Colors.grey.shade100;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with Status Badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Service Icon
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          order.serviceIcon,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Service Name & Order ID
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.serviceName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${isRTL ? 'رقم الطلب' : 'Order ID'}: ${order.id}',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.grayMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Status Badge - positioned at top right
              Positioned(
                top: 12,
                right: isRTL ? null : 12,
                left: isRTL ? 12 : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: getStatusBackgroundColor(),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    order.statusText,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: getStatusColor(),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 1, color: Colors.grey),

          // Order Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: AppColors.grayMedium,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '$order.date - ${order.time}',
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isRTL ? 'الإجمالي' : 'Total',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.grayMedium,
                      ),
                    ),
                    Text(
                      '${order.price} ${isRTL ? 'ر.س' : 'SAR'}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(children: _getActionButtons()),
          ),
        ],
      ),
    );
  }

  List<Widget> _getActionButtons() {
    switch (order.status) {
      case OrderStatus.pending:
        return [
          Expanded(
            child: ElevatedButton(
              onPressed: onTrackOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                isRTL ? 'تتبع الطلب' : 'Track Order',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton(
              onPressed: onCancelOrder,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey.shade300),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                isRTL ? 'إلغاء الطلب' : 'Cancel',
                style: TextStyle(fontSize: 14, color: Colors.red.shade600),
              ),
            ),
          ),
        ];

      case OrderStatus.completed:
        return [
          Expanded(
            child: OutlinedButton(
              onPressed: onRateService,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.primaryOrange),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                isRTL ? 'تقييم الخدمة' : 'Rate',
                style: TextStyle(fontSize: 14, color: AppColors.primaryOrange),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: onReorder,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                isRTL ? 'إعادة حجز' : 'Reorder',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ];

      case OrderStatus.cancelled:
        return [
          Expanded(
            child: ElevatedButton(
              onPressed: onReorder,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryOrange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text(
                isRTL ? 'حجز مرة أخرى' : 'Book Again',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ];

      default:
        return [];
    }
  }
}
