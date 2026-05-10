import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tradegouser/provider/cart_provider.dart';
import 'package:tradegouser/widgets/home/home_bar.dart';
import '../core/constants/app_strings.dart';
import '../widgets/home/service_toggle.dart';
import '../widgets/home/location_search_bar.dart';
import '../widgets/home/trust_indicators.dart';
import '../widgets/home/promo_banner.dart';
import '../widgets/home/categories_grid.dart';
import '../widgets/home/products_section.dart';
import '../widgets/home/services_section.dart';
import '../widgets/home/bottom_nav_bar.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isRTL;

  const HomeScreen({super.key, required this.isRTL});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late bool _isRTL;
  ServiceType _serviceType = ServiceType.products;
  NavItem _selectedNavItem = NavItem.home;
  bool _showPromoBanner = true;

  @override
  void initState() {
    super.initState();
    _isRTL = widget.isRTL;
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
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Directionality(
      textDirection: _isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: HomeAppBar(
          isRTL: _isRTL,
          onLanguageTap: _toggleLanguage,
          onLogoutTap: _handleLogout,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Service Toggle
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ServiceToggle(
                  selectedType: _serviceType,
                  onChanged: (type) {
                    setState(() {
                      _serviceType = type;
                    });
                  },
                  isRTL: _isRTL,
                ),
              ),

              const SizedBox(height: 24),

              // Location & Search
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Divider(height: 1, color: Colors.grey),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: LocationSearchBar(isRTL: _isRTL),
              ),

              const SizedBox(height: 24),

              // Trust Indicators (shown only for products)
              if (_serviceType == ServiceType.products)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TrustIndicators(isRTL: _isRTL),
                ),

              const SizedBox(height: 24),

              // Promo Banner (shown only for products)
              if (_serviceType == ServiceType.products && _showPromoBanner)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: PromoBanner(
                    isRTL: _isRTL,
                    onClose: () {
                      setState(() {
                        _showPromoBanner = false;
                      });
                    },
                    onGetDiscount: () {},
                  ),
                ),

              if (_serviceType == ServiceType.products && _showPromoBanner)
                const SizedBox(height: 24),

              // Content based on selected type
              if (_serviceType == ServiceType.products) ...[
                // Categories Grid (Products)
                CategoriesGrid(isRTL: _isRTL),
                const SizedBox(height: 24),

                // Near You Products
                ProductsSection(
                  title: _isRTL ? AppStrings.nearYou : AppStrings.nearYouEn,
                  isRTL: _isRTL,
                  onViewAll: () {},
                ),
                const SizedBox(height: 24),

                // Most Requested Products
                ProductsSection(
                  title: _isRTL
                      ? AppStrings.mostRequested
                      : AppStrings.mostRequestedEn,
                  isRTL: _isRTL,
                  onViewAll: () {},
                ),
              ] else ...[
                // Services Section
                ServicesSection(isRTL: _isRTL),
              ],

              const SizedBox(height: 80),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavBar(
          selectedItem: _selectedNavItem,
          onItemTapped: (item) {
            setState(() {
              _selectedNavItem = item;
            });
          },
          cartItemCount: cartProvider.itemCount,
          isRTL: _isRTL,
        ),
      ),
    );
  }
}
