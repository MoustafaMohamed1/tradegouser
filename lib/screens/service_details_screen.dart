import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tradegouser/screens/my_orders_screen.dart';
import 'package:tradegouser/widgets/home/services_section.dart';
import '../core/constants/app_colors.dart';

class ServiceDetailsScreen extends StatefulWidget {
  final bool isRTL;
  final ServiceModel service;

  const ServiceDetailsScreen({
    super.key,
    required this.isRTL,
    required this.service,
  });

  @override
  State<ServiceDetailsScreen> createState() => _ServiceDetailsScreenState();
}

class _ServiceDetailsScreenState extends State<ServiceDetailsScreen> {
  DateTime _selectedDate = DateTime.now();
  String _selectedTimeSlot = '';

  final List<String> _timeSlots = [
    '09:00 ص',
    '10:00 ص',
    '11:00 ص',
    '12:00 م',
    '01:00 م',
    '02:00 م',
    '03:00 م',
    '04:00 م',
  ];

  List<DateTime> _getNextWeekDays() {
    final List<DateTime> days = [];
    for (int i = 0; i < 7; i++) {
      days.add(DateTime.now().add(Duration(days: i)));
    }
    return days;
  }

  String _formatDate(DateTime date, bool isRTL) {
    if (isRTL) {
      final weekdays = [
        'الأحد',
        'الإثنين',
        'الثلاثاء',
        'الأربعاء',
        'الخميس',
        'الجمعة',
        'السبت',
      ];
      return '${weekdays[date.weekday % 7]}\n${date.day}/${date.month}';
    } else {
      final weekdays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
      return '${weekdays[date.weekday % 7]}\n${date.day}/${date.month}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final nextWeekDays = _getNextWeekDays();

    return Directionality(
      textDirection: widget.isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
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
            widget.isRTL ? 'تفاصيل الخدمة' : 'Service Details',
            style: const TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.share, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero Section
                    _buildHeroSection(),
                    const SizedBox(height: 16),

                    // Pricing & Duration Card
                    _buildPricingCard(),
                    const SizedBox(height: 16),

                    // Description Section
                    _buildDescriptionSection(),
                    const SizedBox(height: 16),

                    // Included Items
                    _buildIncludedItems(),
                    const SizedBox(height: 16),

                    // Booking Schedule
                    _buildBookingSchedule(nextWeekDays),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),

            // Sticky Footer Button
            _buildStickyFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      color: Colors.grey.shade50,
      child: Column(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: widget.service.iconBgColor,
              borderRadius: BorderRadius.circular(60),
              boxShadow: [
                BoxShadow(
                  color: widget.service.iconBgColor.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Center(
              child: Text(
                widget.service.icon,
                style: const TextStyle(fontSize: 60),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.service.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.verified, size: 14, color: Colors.blue.shade700),
                    const SizedBox(width: 4),
                    Text(
                      widget.isRTL ? 'موثق' : 'Verified',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star, size: 18, color: Colors.amber),
              const SizedBox(width: 4),
              Text(
                widget.service.rating.toString(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '(${widget.service.reviews} ${widget.isRTL ? 'تقييم' : 'reviews'})',
                style: TextStyle(fontSize: 14, color: AppColors.grayMedium),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPricingCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.isRTL ? 'السعر' : 'Price',
                  style: TextStyle(fontSize: 14, color: AppColors.grayMedium),
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.service.price} ${widget.isRTL ? 'ر.س' : 'SAR'}',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Container(width: 1, height: 40, color: Colors.grey.shade200),
          Expanded(
            child: Column(
              crossAxisAlignment: widget.isRTL
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Text(
                  widget.isRTL ? 'المدة المتوقعة' : 'Duration',
                  style: TextStyle(fontSize: 14, color: AppColors.grayMedium),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: widget.isRTL
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 20,
                      color: AppColors.grayMedium,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      widget.service.duration,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.isRTL ? 'عن الخدمة' : 'About the Service',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            widget.service.description,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.grayDark,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncludedItems() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.isRTL ? 'الخدمات المشمولة' : 'Services Included',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...widget.service.includedItems.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 18,
                    color: Colors.green.shade600,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(item, style: const TextStyle(fontSize: 14)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingSchedule(List<DateTime> nextWeekDays) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.isRTL ? 'اختر الموعد' : 'Select Date & Time',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          // Date Picker
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: nextWeekDays.length,
              itemBuilder: (context, index) {
                final date = nextWeekDays[index];
                final isSelected =
                    _selectedDate.day == date.day &&
                    _selectedDate.month == date.month &&
                    _selectedDate.year == date.year;
                return GestureDetector(
                  onTap: () => setState(() => _selectedDate = date),
                  child: Container(
                    width: 70,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF2563EB)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF2563EB)
                            : Colors.grey.shade300,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _formatDate(date, widget.isRTL).split('\n')[0],
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatDate(date, widget.isRTL).split('\n')[1],
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : AppColors.grayMedium,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Time Slots
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _timeSlots.map((slot) {
              final isSelected = _selectedTimeSlot == slot;
              return GestureDetector(
                onTap: () => setState(() => _selectedTimeSlot = slot),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF2563EB) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF2563EB)
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: Text(
                    slot,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStickyFooter() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: _selectedTimeSlot.isEmpty
                ? null
                : () {
                    // إظهار رسالة نجاح
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          widget.isRTL
                              ? 'تم تأكيد الحجز بنجاح!'
                              : 'Booking confirmed successfully!',
                        ),
                        backgroundColor: Colors.green,
                      ),
                    );

                    // الانتقال إلى شاشة الطلبات بعد تأكيد الحجز
                    Future.delayed(const Duration(seconds: 1), () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyOrdersScreen(
                            isRTL: widget.isRTL,
                            initialTabIndex: 1, // 1 = قيد التنفيذ
                          ),
                        ),
                      );
                    });
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              disabledBackgroundColor: Colors.grey.shade300,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.isRTL ? 'تأكيد الحجز الآن' : 'Confirm Booking',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${widget.service.price} ${widget.isRTL ? 'ر.س' : 'SAR'}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
