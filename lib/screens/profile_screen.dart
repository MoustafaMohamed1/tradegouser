import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tradegouser/provider/cart_provider.dart';
import 'package:tradegouser/screens/contact_us_screen.dart';
import 'package:tradegouser/screens/edit_profile_screen.dart';
import 'package:tradegouser/screens/help_center_screen.dart';
import 'package:tradegouser/screens/my_orders_screen.dart';
import 'package:tradegouser/screens/terms_screen.dart';
import 'package:tradegouser/widgets/home/bottom_nav_bar.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

import 'notifications_screen.dart';
import 'account_health_screen.dart';
import 'learning_hub_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  final bool isRTL;

  const ProfileScreen({super.key, required this.isRTL});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Directionality(
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        body: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(child: _buildHeader(context)),
            // Menu List
            SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 16),
                _buildMenuItem(
                  icon: Icons.person_outline,
                  title: isRTL
                      ? AppStrings.editProfile
                      : AppStrings.editProfileEn,
                  subtitle: isRTL
                      ? AppStrings.editProfileSubtitle
                      : AppStrings.editProfileSubtitleEn,
                  iconColor: Colors.blue,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditProfileScreen(isRTL: isRTL),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.shopping_bag_outlined,
                  title: isRTL ? AppStrings.myOrders : AppStrings.myOrdersEn,
                  subtitle: isRTL
                      ? AppStrings.myOrdersSubtitle
                      : AppStrings.myOrdersSubtitleEn,
                  iconColor: AppColors.primaryOrange,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyOrdersScreen(isRTL: isRTL),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.notifications_none,
                  title: isRTL
                      ? AppStrings.notifications
                      : AppStrings.notificationsEn,
                  subtitle: isRTL
                      ? AppStrings.notificationsSubtitle
                      : AppStrings.notificationsSubtitleEn,
                  iconColor: Colors.purple,
                  badgeCount: 3,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NotificationsScreen(isRTL: isRTL),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.health_and_safety,
                  title: isRTL
                      ? AppStrings.accountHealth
                      : AppStrings.accountHealthEn,
                  subtitle: isRTL
                      ? AppStrings.accountHealthSubtitle
                      : AppStrings.accountHealthSubtitleEn,
                  iconColor: Colors.green,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AccountHealthScreen(isRTL: isRTL),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.school_outlined,
                  title: isRTL
                      ? AppStrings.learningHub
                      : AppStrings.learningHubEn,
                  subtitle: isRTL
                      ? AppStrings.learningHubSubtitle
                      : AppStrings.learningHubSubtitleEn,
                  iconColor: Colors.teal,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LearningHubScreen(isRTL: isRTL),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.settings_outlined,
                  title: isRTL ? AppStrings.settings : AppStrings.settingsEn,
                  subtitle: isRTL
                      ? AppStrings.settingsSubtitle
                      : AppStrings.settingsSubtitleEn,
                  iconColor: Colors.grey,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SettingsScreen(isRTL: isRTL),
                      ),
                    );
                  },
                ),
                const Divider(height: 32, indent: 16, endIndent: 16),
                _buildMenuItem(
                  icon: Icons.help_outline,
                  title: isRTL
                      ? AppStrings.helpCenter
                      : AppStrings.helpCenterEn,
                  subtitle: isRTL
                      ? AppStrings.helpCenterSubtitle
                      : AppStrings.helpCenterSubtitleEn,
                  iconColor: Colors.orange,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HelpCenterScreen(isRTL: isRTL),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.mail_outline,
                  title: isRTL ? AppStrings.contactUs : AppStrings.contactUsEn,
                  subtitle: isRTL
                      ? AppStrings.contactUsSubtitle
                      : AppStrings.contactUsSubtitleEn,
                  iconColor: Colors.indigo,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ContactUsScreen(isRTL: isRTL),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.description_outlined,
                  title: isRTL ? AppStrings.terms : AppStrings.termsEn,
                  subtitle: isRTL
                      ? AppStrings.termsSubtitle
                      : AppStrings.termsSubtitleEn,
                  iconColor: Colors.brown,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TermsScreen(isRTL: isRTL),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 80),
              ]),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavBar(
          selectedItem: NavItem.profile,
          onItemTapped: (item) {},
          cartItemCount: cartProvider.itemCount,
          isRTL: isRTL,
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkBlue,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
              ],
            ),
            child: const CircleAvatar(
              radius: 48,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 50, color: AppColors.darkBlue),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'أحمد محمد',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'ahmed@example.com',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              isRTL
                  ? '${AppStrings.memberSince} 2024'
                  : '${AppStrings.memberSinceEn} 2024',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
    required VoidCallback onTap,
    int? badgeCount,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: AppColors.grayMedium),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (badgeCount != null && badgeCount > 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  badgeCount.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            const SizedBox(width: 8),
            Icon(
              isRTL ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grayMedium,
            ),
          ],
        ),
      ),
    );
  }
}
