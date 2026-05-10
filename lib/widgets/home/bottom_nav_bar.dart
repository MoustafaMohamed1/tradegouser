import 'package:flutter/material.dart';
import 'package:tradegouser/screens/cart_screen.dart';
import 'package:tradegouser/screens/home_screen.dart';
import 'package:tradegouser/screens/my_orders_screen.dart';
import 'package:tradegouser/screens/profile_screen.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

enum NavItem { home, orders, cart, profile }

class BottomNavBar extends StatelessWidget {
  final NavItem selectedItem;
  final ValueChanged<NavItem> onItemTapped;
  final int cartItemCount;
  final bool isRTL;
  final bool hasOrderUpdate;

  const BottomNavBar({
    super.key,
    required this.selectedItem,
    required this.onItemTapped,
    this.cartItemCount = 0,
    required this.isRTL,
    this.hasOrderUpdate = false,
  });

  void _navigateToScreen(BuildContext context, NavItem item) {
    switch (item) {
      case NavItem.home:
        if (selectedItem != NavItem.home) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen(isRTL: isRTL)),
          );
        }
        break;
      case NavItem.orders:
        if (selectedItem != NavItem.orders) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MyOrdersScreen(isRTL: isRTL),
            ),
          );
        }
        break;
      case NavItem.cart:
        if (selectedItem != NavItem.cart) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CartScreen(isRTL: isRTL)),
          );
        }
        break;
      case NavItem.profile:
        if (selectedItem != NavItem.profile) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfileScreen(isRTL: isRTL),
            ),
          );
        }
        break;
    }
    onItemTapped(item);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: BottomNavigationBar(
        currentIndex: selectedItem.index,
        onTap: (index) => _navigateToScreen(context, NavItem.values[index]),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryOrange,
        unselectedItemColor: AppColors.grayMedium,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: [
          // Home Item
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.home_outlined),
                if (selectedItem == NavItem.home)
                  Positioned(
                    top: -5,
                    child: Container(
                      width: 20,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
            activeIcon: const Icon(Icons.home),
            label: isRTL ? AppStrings.home : AppStrings.homeEn,
          ),

          // Orders Item
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_bag_outlined),
                // Badge for orders update
                if (hasOrderUpdate)
                  Positioned(
                    top: -5,
                    right: -8,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryOrange,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                if (selectedItem == NavItem.orders)
                  Positioned(
                    bottom: -12,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: 20,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
            activeIcon: const Icon(Icons.shopping_bag),
            label: isRTL ? AppStrings.orders : AppStrings.ordersEn,
          ),

          // Cart Item
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined),
                if (cartItemCount > 0)
                  Positioned(
                    top: -8,
                    right: -12,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppColors.primaryOrange,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Text(
                        cartItemCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                if (selectedItem == NavItem.cart)
                  Positioned(
                    bottom: -12,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: 20,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
            activeIcon: const Icon(Icons.shopping_cart),
            label: isRTL ? AppStrings.cart : AppStrings.cartEn,
          ),

          // Profile Item
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.person_outline),
                if (selectedItem == NavItem.profile)
                  Positioned(
                    bottom: -12,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: 20,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
            activeIcon: const Icon(Icons.person),
            label: isRTL ? AppStrings.profile : AppStrings.profileEn,
          ),
        ],
      ),
    );
  }
}
