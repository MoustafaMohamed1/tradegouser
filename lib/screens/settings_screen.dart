import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  final bool isRTL;

  const SettingsScreen({super.key, required this.isRTL});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  String _selectedLanguage = 'العربية';

  void _toggleLanguage() {
    setState(() {
      if (_selectedLanguage == 'العربية') {
        _selectedLanguage = 'English';
      } else {
        _selectedLanguage = 'العربية';
      }
    });

    // تغيير اتجاه التطبيق
    if (_selectedLanguage == 'English') {
      SystemChannels.textInput.invokeMethod('TextInput.setDirection', 'ltr');
    } else {
      SystemChannels.textInput.invokeMethod('TextInput.setDirection', 'rtl');
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(widget.isRTL ? 'تم تغيير اللغة' : 'Language changed'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _toggleDarkMode() {
    setState(() {
      _darkModeEnabled = !_darkModeEnabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _darkModeEnabled
              ? (widget.isRTL ? 'تم تفعيل الوضع الليلي' : 'Dark mode enabled')
              : (widget.isRTL ? 'تم إلغاء الوضع الليلي' : 'Dark mode disabled'),
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _toggleNotifications() {
    setState(() {
      _notificationsEnabled = !_notificationsEnabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _notificationsEnabled
              ? (widget.isRTL ? 'تم تفعيل الإشعارات' : 'Notifications enabled')
              : (widget.isRTL
                    ? 'تم إيقاف الإشعارات'
                    : 'Notifications disabled'),
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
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
            widget.isRTL ? Icons.arrow_forward : Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.isRTL ? 'الإعدادات' : 'Settings',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildSection(
            title: widget.isRTL ? 'تفضيلات التطبيق' : 'App Preferences',
            children: [
              _buildSwitchTile(
                icon: Icons.notifications,
                title: widget.isRTL ? 'الإشعارات' : 'Notifications',
                subtitle: widget.isRTL
                    ? 'استلام التنبيهات والتحديثات'
                    : 'Receive alerts and updates',
                value: _notificationsEnabled,
                onChanged: (_) => _toggleNotifications(),
              ),
              _buildSwitchTile(
                icon: Icons.dark_mode,
                title: widget.isRTL ? 'الوضع الليلي' : 'Dark Mode',
                subtitle: widget.isRTL
                    ? 'تغيير مظهر التطبيق'
                    : 'Change app appearance',
                value: _darkModeEnabled,
                onChanged: (_) => _toggleDarkMode(),
              ),
              _buildLanguageTile(),
            ],
          ),
          _buildSection(
            title: widget.isRTL ? 'الخصوصية والأمان' : 'Privacy & Security',
            children: [
              _buildNavTile(
                icon: Icons.lock,
                title: widget.isRTL ? 'تغيير كلمة المرور' : 'Change Password',
                subtitle: widget.isRTL
                    ? 'تحديث كلمة المرور الخاصة بك'
                    : 'Update your password',
                onTap: () => _showSnackBar(
                  widget.isRTL ? 'تغيير كلمة المرور' : 'Change Password',
                ),
              ),
              _buildNavTile(
                icon: Icons.security,
                title: widget.isRTL
                    ? 'المصادقة الثنائية'
                    : 'Two-Factor Authentication',
                subtitle: widget.isRTL
                    ? 'تعزيز أمان حسابك'
                    : 'Enhance account security',
                onTap: () =>
                    _showSnackBar(widget.isRTL ? 'المصادقة الثنائية' : '2FA'),
              ),
              _buildNavTile(
                icon: Icons.data_usage,
                title: widget.isRTL ? 'البيانات والخصوصية' : 'Data & Privacy',
                subtitle: widget.isRTL
                    ? 'إدارة بياناتك الشخصية'
                    : 'Manage your personal data',
                onTap: () => _showSnackBar(
                  widget.isRTL ? 'البيانات والخصوصية' : 'Data & Privacy',
                ),
              ),
            ],
          ),
          _buildSection(
            title: widget.isRTL ? 'حول التطبيق' : 'About',
            children: [
              _buildNavTile(
                icon: Icons.info,
                title: widget.isRTL ? 'عن التطبيق' : 'About App',
                subtitle: 'Version 1.0.0',
                onTap: () =>
                    _showSnackBar(widget.isRTL ? 'عن التطبيق' : 'About App'),
              ),
              _buildNavTile(
                icon: Icons.star,
                title: widget.isRTL ? 'قيم التطبيق' : 'Rate App',
                subtitle: widget.isRTL
                    ? 'شارك رأيك في المتجر'
                    : 'Share your feedback',
                onTap: () =>
                    _showSnackBar(widget.isRTL ? 'تقييم التطبيق' : 'Rate App'),
              ),
              _buildNavTile(
                icon: Icons.share,
                title: widget.isRTL ? 'شارك التطبيق' : 'Share App',
                subtitle: widget.isRTL
                    ? 'دعوة الأصدقاء للتطبيق'
                    : 'Invite friends',
                onTap: () => _showSnackBar(
                  widget.isRTL ? 'مشاركة التطبيق' : 'Share App',
                ),
              ),
            ],
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.grayMedium,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primaryOrange, size: 22),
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
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: AppColors.grayMedium),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primaryOrange,
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageTile() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.language,
              color: AppColors.primaryOrange,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Language',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  _selectedLanguage,
                  style: TextStyle(fontSize: 12, color: AppColors.grayMedium),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: _toggleLanguage,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                widget.isRTL ? 'تغيير' : 'Change',
                style: TextStyle(
                  color: AppColors.primaryOrange,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primaryOrange.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primaryOrange, size: 22),
      ),
      title: Text(title),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12, color: AppColors.grayMedium),
      ),
      trailing: Icon(
        widget.isRTL ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
        size: 16,
        color: AppColors.grayMedium,
      ),
    );
  }
}
