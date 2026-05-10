import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../screens/service_details_screen.dart';
import 'service_card.dart';

class ServicesSection extends StatelessWidget {
  final bool isRTL;

  const ServicesSection({super.key, required this.isRTL});

  @override
  Widget build(BuildContext context) {
    final services = _getServicesData();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isRTL ? 'خدمات متاحة بالقرب منك' : 'Services Near You',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  isRTL ? AppStrings.viewAll : AppStrings.viewAllEn,
                  style: const TextStyle(
                    color: AppColors.primaryOrange,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Services List
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: services.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ServiceCard(service: services[index], isRTL: isRTL),
            );
          },
        ),
      ],
    );
  }

  List<ServiceModel> _getServicesData() {
    return [
      ServiceModel(
        id: '1',
        name: isRTL ? 'تنظيف منازل' : 'Home Cleaning',
        description: isRTL
            ? 'خدمة تنظيف شاملة للمنازل'
            : 'Comprehensive home cleaning service',
        price: '150',
        duration: isRTL ? 'ساعتين' : '2 hours',
        rating: 4.9,
        reviews: 128,
        icon: '🧹',
        iconBgColor: Colors.blue.shade50,
        isAvailable: true,
        isVerified: true,
        includedItems: isRTL
            ? ['تنظيف الأرضيات', 'مسح الغبار', 'تنظيف المطبخ', 'ترتيب الغرف']
            : [
                'Floor cleaning',
                'Dusting',
                'Kitchen cleaning',
                'Room organizing',
              ],
      ),
      ServiceModel(
        id: '2',
        name: isRTL ? 'سباكة' : 'Plumbing',
        description: isRTL
            ? 'إصلاح جميع مشاكل السباكة'
            : 'Fix all plumbing issues',
        price: '200',
        duration: isRTL ? 'ساعة' : '1 hour',
        rating: 4.8,
        reviews: 95,
        icon: '🔧',
        iconBgColor: Colors.green.shade50,
        isAvailable: true,
        isVerified: true,
        includedItems: isRTL
            ? ['إصلاح التسريبات', 'تركيب الصنابير', 'تسليك المجاري']
            : ['Leak repair', 'Faucet installation', 'Drain cleaning'],
      ),
      ServiceModel(
        id: '3',
        name: isRTL ? 'كهرباء' : 'Electrical',
        description: isRTL
            ? 'خدمات كهربائية منزلية'
            : 'Home electrical services',
        price: '180',
        duration: isRTL ? 'ساعة' : '1 hour',
        rating: 4.7,
        reviews: 73,
        icon: '💡',
        iconBgColor: Colors.orange.shade50,
        isAvailable: true,
        isVerified: true,
        includedItems: isRTL
            ? ['تركيب الإضاءة', 'إصلاح الأعطال', 'تمديد الأسلاك']
            : ['Lighting installation', 'Fault repair', 'Wiring'],
      ),
      ServiceModel(
        id: '4',
        name: isRTL ? 'تكييف' : 'AC Repair',
        description: isRTL
            ? 'صيانة وتركيب أجهزة التكييف'
            : 'AC maintenance and installation',
        price: '250',
        duration: isRTL ? 'ساعتين' : '2 hours',
        rating: 4.9,
        reviews: 156,
        icon: '❄️',
        iconBgColor: Colors.cyan.shade50,
        isAvailable: true,
        isVerified: true,
        includedItems: isRTL
            ? ['تنظيف الفلاتر', 'فحص الغاز', 'شحن الفريون']
            : ['Filter cleaning', 'Gas check', 'Freon refill'],
      ),
      ServiceModel(
        id: '5',
        name: isRTL ? 'نجارة' : 'Carpentry',
        description: isRTL
            ? 'تصنيع وتركيب الأثاث الخشبي'
            : 'Wooden furniture manufacturing',
        price: '300',
        duration: isRTL ? '٣ ساعات' : '3 hours',
        rating: 4.6,
        reviews: 42,
        icon: '🪚',
        iconBgColor: Colors.brown.shade50,
        isAvailable: false,
        isVerified: true,
        includedItems: isRTL
            ? ['تصنيع دواليب', 'تركيب مطابخ', 'إصلاح الأثاث']
            : ['Cabinet making', 'Kitchen installation', 'Furniture repair'],
      ),
    ];
  }
}

// Service Model
class ServiceModel {
  final String id;
  final String name;
  final String description;
  final String price;
  final String duration;
  final double rating;
  final int reviews;
  final String icon;
  final Color iconBgColor;
  final bool isAvailable;
  final bool isVerified;
  final List<String> includedItems;

  ServiceModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.rating,
    required this.reviews,
    required this.icon,
    required this.iconBgColor,
    required this.isAvailable,
    required this.isVerified,
    required this.includedItems,
  });
}
