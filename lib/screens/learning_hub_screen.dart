import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class LearningHubScreen extends StatelessWidget {
  final bool isRTL;

  const LearningHubScreen({super.key, required this.isRTL});

  @override
  Widget build(BuildContext context) {
    final List<LearningItem> items = [
      LearningItem(
        title: isRTL ? 'كيف تزيد من مبيعاتك؟' : 'How to increase your sales?',
        description: isRTL
            ? 'نصائح فعالة لتعزيز مبيعاتك عبر المنصة'
            : 'Effective tips to boost your sales on the platform',
        duration: '5 دقائق',
        imageColor: Colors.orange,
      ),
      LearningItem(
        title: isRTL ? 'دليل التسويق الرقمي' : 'Digital Marketing Guide',
        description: isRTL
            ? 'تعلم أساسيات التسويق عبر وسائل التواصل'
            : 'Learn social media marketing basics',
        duration: '10 دقائق',
        imageColor: Colors.blue,
      ),
      LearningItem(
        title: isRTL ? 'خدمة العملاء المتميزة' : 'Excellent Customer Service',
        description: isRTL
            ? 'كيفية التعامل مع العملاء وبناء علاقات قوية'
            : 'How to handle customers and build strong relationships',
        duration: '8 دقائق',
        imageColor: Colors.green,
      ),
      LearningItem(
        title: isRTL ? 'إدارة الوقت للمشاريع' : 'Time Management for Projects',
        description: isRTL
            ? 'تقنيات تنظيم الوقت لإنجاز المزيد'
            : 'Time organization techniques to achieve more',
        duration: '6 دقائق',
        imageColor: Colors.purple,
      ),
    ];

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
          isRTL ? 'مركز التعلم' : 'Learning Hub',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return _buildLearningCard(items[index]);
        },
      ),
    );
  }

  Widget _buildLearningCard(LearningItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: item.imageColor.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
            child: Center(
              child: Icon(
                Icons.play_circle_filled,
                size: 40,
                color: item.imageColor,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    style: TextStyle(fontSize: 11, color: AppColors.grayMedium),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 12,
                        color: AppColors.grayMedium,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.duration,
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.grayMedium,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LearningItem {
  final String title;
  final String description;
  final String duration;
  final Color imageColor;

  LearningItem({
    required this.title,
    required this.description,
    required this.duration,
    required this.imageColor,
  });
}
