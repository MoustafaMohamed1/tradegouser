import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tradegouser/widgets/home/home_bar.dart';
import 'package:tradegouser/widgets/home/services_section.dart';
import 'package:tradegouser/widgets/order_card.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../widgets/home/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'service_details_screen.dart';

class MyOrdersScreen extends StatefulWidget {
  final bool isRTL;
  final int initialTabIndex; // 0: All, 1: Pending, 2: Completed, 3: Cancelled

  const MyOrdersScreen({
    super.key,
    required this.isRTL,
    this.initialTabIndex = 0,
  });

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen>
    with SingleTickerProviderStateMixin {
  late bool _isRTL;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _isRTL = widget.isRTL;
    _tabController = TabController(
      length: 4,
      vsync: this,
      initialIndex: widget.initialTabIndex,
    );
    _updateDirection();
  }

  void _updateDirection() {
    if (_isRTL) {
      SystemChannels.textInput.invokeMethod('TextInput.setDirection', 'rtl');
    } else {
      SystemChannels.textInput.invokeMethod('TextInput.setDirection', 'ltr');
    }
  }

  void _toggleLanguage() {
    setState(() {
      _isRTL = !_isRTL;
      _updateDirection();
    });
  }

  void _handleLogout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen(isRTL: _isRTL)),
      (route) => false,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: _isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: HomeAppBar(
          isRTL: _isRTL,
          onLanguageTap: _toggleLanguage,
          onLogoutTap: _handleLogout,
        ),
        body: Column(
          children: [
            // Tab Bar
            Container(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                labelColor: AppColors.primaryOrange,
                unselectedLabelColor: AppColors.grayMedium,
                indicatorColor: AppColors.primaryOrange,
                indicatorWeight: 3,
                labelStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                ),
                tabs: [
                  Tab(text: _isRTL ? 'الكل' : 'All'),
                  Tab(text: _isRTL ? 'قيد التنفيذ' : 'Active'),
                  Tab(text: _isRTL ? 'المكتملة' : 'Completed'),
                  Tab(text: _isRTL ? 'الملغية' : 'Cancelled'),
                ],
              ),
            ),

            // Tab Bar View
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildOrdersList(OrderStatus.all),
                  _buildOrdersList(OrderStatus.pending),
                  _buildOrdersList(OrderStatus.completed),
                  _buildOrdersList(OrderStatus.cancelled),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavBar(
          selectedItem: NavItem.orders, // تفعيل تبويب الطلبات
          onItemTapped: (item) {
            if (item == NavItem.home) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeScreen(isRTL: _isRTL),
                ),
              );
            } else if (item == NavItem.orders) {
              // Already on orders screen
            }
          },
          cartItemCount: 6,
          isRTL: _isRTL,
        ),
      ),
    );
  }

  Widget _buildOrdersList(OrderStatus status) {
    final orders = _getOrdersByStatus(status);

    if (orders.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: OrderCard(
            order: orders[index],
            isRTL: _isRTL,
            onTrackOrder: () {
              _showTrackingDialog(orders[index]);
            },
            onCancelOrder: () {
              _showCancelDialog(orders[index]);
            },
            onRateService: () {
              _showRatingDialog(orders[index]);
            },
            onReorder: () {
              _reorderService(orders[index]);
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_bag_outlined,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            _isRTL ? 'لا توجد طلبات' : 'No orders found',
            style: TextStyle(
              fontSize: 18,
              color: AppColors.grayMedium,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _isRTL
                ? 'عندما تقوم بحجز خدمة، ستظهر هنا'
                : 'When you book a service, it will appear here',
            style: TextStyle(fontSize: 14, color: AppColors.grayMedium),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeScreen(isRTL: _isRTL),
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
              _isRTL ? 'تصفح الخدمات' : 'Browse Services',
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  List<OrderModel> _getOrdersByStatus(OrderStatus status) {
    final allOrders = _getSampleOrders();

    switch (status) {
      case OrderStatus.all:
        return allOrders;
      case OrderStatus.pending:
        return allOrders
            .where((order) => order.status == OrderStatus.pending)
            .toList();
      case OrderStatus.completed:
        return allOrders
            .where((order) => order.status == OrderStatus.completed)
            .toList();
      case OrderStatus.cancelled:
        return allOrders
            .where((order) => order.status == OrderStatus.cancelled)
            .toList();
    }
  }

  List<OrderModel> _getSampleOrders() {
    return [
      OrderModel(
        id: 'ORD-001',
        serviceName: _isRTL ? 'تنظيف منازل' : 'Home Cleaning',
        serviceIcon: '🧹',
        date: _isRTL ? '15 مايو، 2024' : 'May 15, 2024',
        time: '10:00 ص',
        price: '150',
        status: OrderStatus.pending,
        statusText: _isRTL ? 'قيد الانتظار' : 'Pending',
      ),
      OrderModel(
        id: 'ORD-002',
        serviceName: _isRTL ? 'سباكة' : 'Plumbing Service',
        serviceIcon: '🔧',
        date: _isRTL ? '14 مايو، 2024' : 'May 14, 2024',
        time: '02:00 م',
        price: '200',
        status: OrderStatus.completed,
        statusText: _isRTL ? 'مكتمل' : 'Completed',
      ),
      OrderModel(
        id: 'ORD-003',
        serviceName: _isRTL ? 'كهرباء' : 'Electrical Service',
        serviceIcon: '💡',
        date: _isRTL ? '13 مايو، 2024' : 'May 13, 2024',
        time: '11:00 ص',
        price: '180',
        status: OrderStatus.completed,
        statusText: _isRTL ? 'مكتمل' : 'Completed',
      ),
      OrderModel(
        id: 'ORD-004',
        serviceName: _isRTL ? 'تكييف' : 'AC Repair',
        serviceIcon: '❄️',
        date: _isRTL ? '12 مايو، 2024' : 'May 12, 2024',
        time: '03:00 م',
        price: '250',
        status: OrderStatus.cancelled,
        statusText: _isRTL ? 'ملغي' : 'Cancelled',
      ),
    ];
  }

  void _showTrackingDialog(OrderModel order) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(_isRTL ? 'تتبع الطلب' : 'Track Order'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.map, size: 80, color: AppColors.primaryOrange),
            const SizedBox(height: 16),
            Text(
              _isRTL ? 'رقم الطلب: ${order.id}' : 'Order ID: ${order.id}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              _isRTL ? 'جارٍ تجهيز طلبك' : 'Preparing your order',
              style: TextStyle(color: AppColors.grayMedium),
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: 0.5,
              backgroundColor: Colors.grey.shade200,
              color: AppColors.primaryOrange,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(_isRTL ? 'إغلاق' : 'Close'),
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(OrderModel order) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(_isRTL ? 'إلغاء الطلب' : 'Cancel Order'),
        content: Text(
          _isRTL
              ? 'هل أنت متأكد من إلغاء طلب ${order.serviceName}؟'
              : 'Are you sure you want to cancel ${order.serviceName}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              _isRTL ? 'تراجع' : 'Back',
              style: const TextStyle(color: AppColors.grayMedium),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(_isRTL ? 'تم إلغاء الطلب' : 'Order cancelled'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(_isRTL ? 'تأكيد الإلغاء' : 'Confirm'),
          ),
        ],
      ),
    );
  }

  void _showRatingDialog(OrderModel order) {
    double rating = 4.0;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(_isRTL ? 'تقييم الخدمة' : 'Rate Service'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                order.serviceName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(
                      index < rating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 32,
                    ),
                    onPressed: () {
                      setState(() {
                        rating = index + 1.0;
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  hintText: _isRTL ? 'اكتب تقييمك...' : 'Write your review...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                maxLines: 3,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(_isRTL ? 'إلغاء' : 'Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _isRTL ? 'شكراً لتقييمك' : 'Thank you for your rating',
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryOrange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(_isRTL ? 'إرسال' : 'Submit'),
            ),
          ],
        ),
      ),
    );
  }

  void _reorderService(OrderModel order) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ServiceDetailsScreen(
          isRTL: _isRTL,
          service: ServiceModel(
            id: order.id,
            name: order.serviceName,
            description: _isRTL ? 'خدمة احترافية' : 'Professional service',
            price: order.price,
            duration: _isRTL ? 'ساعتين' : '2 hours',
            rating: 4.8,
            reviews: 100,
            icon: order.serviceIcon,
            iconBgColor: Colors.blue.shade50,
            isAvailable: true,
            isVerified: true,
            includedItems: [],
          ),
        ),
      ),
    );
  }
}

// Order Status Enum
enum OrderStatus { all, pending, completed, cancelled }

// Order Model
class OrderModel {
  final String id;
  final String serviceName;
  final String serviceIcon;
  final String date;
  final String time;
  final String price;
  final OrderStatus status;
  final String statusText;

  OrderModel({
    required this.id,
    required this.serviceName,
    required this.serviceIcon,
    required this.date,
    required this.time,
    required this.price,
    required this.status,
    required this.statusText,
  });
}
