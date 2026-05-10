import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class HelpCenterScreen extends StatelessWidget {
  final bool isRTL;

  const HelpCenterScreen({super.key, required this.isRTL});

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
          isRTL ? 'مركز المساعدة' : 'Help Center',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildFaqItem(
            'كيف يمكنني إنشاء حساب؟',
            'يمكنك إنشاء حساب جديد من خلال الضغط على زر "إنشاء حساب" في شاشة تسجيل الدخول.',
          ),
          _buildFaqItem(
            'كيف يمكنني إضافة منتج؟',
            'يمكنك إضافة منتج جديد من خلال الذهاب إلى لوحة التحكم ثم الضغط على "إضافة منتج".',
          ),
          _buildFaqItem(
            'ماذا أفعل إذا واجهت مشكلة في الدفع؟',
            'يرجى التواصل مع فريق الدعم الفني عبر قسم "تواصل معنا".',
          ),
          _buildFaqItem(
            'كيف يمكنني تتبع طلبي؟',
            'يمكنك تتبع طلبك من خلال الذهاب إلى قسم "طلباتي" واختيار "تتبع الطلب".',
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              answer,
              style: TextStyle(color: AppColors.grayDark, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
