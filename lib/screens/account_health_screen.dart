import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class AccountHealthScreen extends StatefulWidget {
  final bool isRTL;

  const AccountHealthScreen({super.key, required this.isRTL});

  @override
  State<AccountHealthScreen> createState() => _AccountHealthScreenState();
}

class _AccountHealthScreenState extends State<AccountHealthScreen> {
  double _healthScore = 85.0; // 0-100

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
          widget.isRTL ? 'صحة الحساب' : 'Account Health',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildHealthGauge(),
            const SizedBox(height: 24),
            _buildHealthStats(),
            const SizedBox(height: 24),
            _buildPolicyWarnings(),
            const SizedBox(height: 24),
            _buildRecommendations(),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthGauge() {
    Color getColor() {
      if (_healthScore >= 80) return Colors.green;
      if (_healthScore >= 60) return Colors.orange;
      return Colors.red;
    }

    String getStatus() {
      if (_healthScore >= 80) return widget.isRTL ? 'ممتازة' : 'Excellent';
      if (_healthScore >= 60) return widget.isRTL ? 'جيدة' : 'Good';
      return widget.isRTL ? 'تحتاج انتباه' : 'Needs Attention';
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Text(
            widget.isRTL ? 'نقاط صحّة الحساب' : 'Account Health Score',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 150,
                height: 150,
                child: CircularProgressIndicator(
                  value: _healthScore / 100,
                  strokeWidth: 12,
                  backgroundColor: Colors.grey.shade200,
                  color: getColor(),
                ),
              ),
              Column(
                children: [
                  Text(
                    '${_healthScore.toInt()}%',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: getColor(),
                    ),
                  ),
                  Text(
                    getStatus(),
                    style: TextStyle(fontSize: 14, color: getColor()),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHealthStats() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          _buildStatRow('الأمان', 'عالٍ', Colors.green),
          const Divider(),
          _buildStatRow('اكتمال الملف', '85%', Colors.orange),
          const Divider(),
          _buildStatRow('الالتزام بالسياسات', 'ممتاز', Colors.green),
          const Divider(),
          _buildStatRow('نشاط الحساب', 'منتظم', Colors.green),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPolicyWarnings() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber, color: Colors.orange),
              const SizedBox(width: 8),
              Text(
                widget.isRTL ? 'تنبيهات السياسات' : 'Policy Warnings',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.info, color: Colors.orange),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.isRTL
                        ? 'لم يتم العثور على أي مخالفات. حسابك في حالة جيدة.'
                        : 'No violations found. Your account is in good standing.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.orange.shade800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendations() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.isRTL ? 'توصيات لتحسين حسابك' : 'Recommendations',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildRecommendationItem(
            icon: Icons.verified_user,
            title: widget.isRTL ? 'أكمل ملفك الشخصي' : 'Complete your profile',
            description: widget.isRTL
                ? 'أضف صورة وبيانات إضافية لزيادة المصداقية'
                : 'Add photo and more info to increase credibility',
          ),
          _buildRecommendationItem(
            icon: Icons.star,
            title: widget.isRTL
                ? 'احصل على تقييمات إيجابية'
                : 'Get positive reviews',
            description: widget.isRTL
                ? 'قدم خدمة ممتازة للحصول على تقييمات 5 نجوم'
                : 'Provide excellent service to get 5-star ratings',
          ),
          _buildRecommendationItem(
            icon: Icons.security,
            title: widget.isRTL
                ? 'فعّل المصادقة الثنائية'
                : 'Enable two-factor authentication',
            description: widget.isRTL
                ? 'عزز أمان حسابك بميزة المصادقة الثنائية'
                : 'Enhance your account security with 2FA',
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primaryOrange, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(fontSize: 11, color: AppColors.grayMedium),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
