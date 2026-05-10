import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class TermsScreen extends StatelessWidget {
  final bool isRTL;

  const TermsScreen({super.key, required this.isRTL});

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
          isRTL ? 'الشروط والأحكام' : 'Terms & Conditions',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: '1. قبول الشروط',
              content:
                  'باستخدامك لهذا التطبيق، فإنك توافق على الالتزام بهذه الشروط والأحكام.',
            ),
            _buildSection(
              title: '2. الخصوصية',
              content:
                  'نحن نحترم خصوصية مستخدمينا ونلتزم بحماية بياناتهم الشخصية.',
            ),
            _buildSection(
              title: '3. الاستخدام المسموح',
              content:
                  'يُسمح باستخدام التطبيق فقط للأغراض القانونية والمشروعة.',
            ),
            _buildSection(
              title: '4. المسؤولية',
              content:
                  'لا نتحمل مسؤولية أي أضرار ناتجة عن سوء استخدام التطبيق.',
            ),
            _buildSection(
              title: '5. التعديلات',
              content:
                  'نحتفظ بالحق في تعديل هذه الشروط في أي وقت دون إشعار مسبق.',
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            content,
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
}
