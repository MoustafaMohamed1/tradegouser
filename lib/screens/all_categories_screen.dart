import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tradegouser/widgets/home/home_bar.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../widgets/home/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'sub_categories_screen.dart';
import '../models/category_model.dart';

class AllCategoriesScreen extends StatefulWidget {
  final bool isRTL;

  const AllCategoriesScreen({super.key, required this.isRTL});

  @override
  State<AllCategoriesScreen> createState() => _AllCategoriesScreenState();
}

class _AllCategoriesScreenState extends State<AllCategoriesScreen> {
  late bool _isRTL;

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
      MaterialPageRoute(builder: (context) => HomeScreen(isRTL: _isRTL)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: _isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: HomeAppBar(
          isRTL: _isRTL,
          onLanguageTap: _toggleLanguage,
          onLogoutTap: _handleLogout,
        ),
        body: Column(
          children: [
            _buildNavigationBar(),
            Expanded(child: _buildCategoriesGrid()),
          ],
        ),
        bottomNavigationBar: BottomNavBar(
          selectedItem: NavItem.home,
          onItemTapped: (item) {
            if (item == NavItem.home) {
              Navigator.pop(context);
            }
          },
          cartItemCount: 6,
          isRTL: _isRTL,
        ),
      ),
    );
  }

  Widget _buildNavigationBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _isRTL ? Icons.arrow_forward : Icons.arrow_back,
                color: AppColors.darkBlue,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _isRTL ? 'جميع الفئات' : 'All Categories',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesGrid() {
    final categories = _getCategoriesData();

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return _buildCategoryCard(category);
      },
    );
  }

  List<CategoryData> _getCategoriesData() {
    if (_isRTL) {
      return [
        CategoryData(
          id: '1',
          name: 'بقالة',
          icon: '🛒',
          itemCount: '245',
          color: Colors.green.shade100,
        ),
        CategoryData(
          id: '2',
          name: 'مطاعم',
          icon: '🍔',
          itemCount: '128',
          color: Colors.orange.shade100,
        ),
        CategoryData(
          id: '3',
          name: 'صيدلية',
          icon: '💊',
          itemCount: '89',
          color: Colors.blue.shade100,
        ),
        CategoryData(
          id: '4',
          name: 'إلكترونيات',
          icon: '📱',
          itemCount: '312',
          color: Colors.purple.shade100,
        ),
        CategoryData(
          id: '5',
          name: 'أزياء',
          icon: '👕',
          itemCount: '567',
          color: Colors.pink.shade100,
        ),
        CategoryData(
          id: '6',
          name: 'منزل',
          icon: '🏠',
          itemCount: '234',
          color: Colors.teal.shade100,
        ),
        CategoryData(
          id: '7',
          name: 'رياضة',
          icon: '⚽',
          itemCount: '156',
          color: Colors.cyan.shade100,
        ),
        CategoryData(
          id: '8',
          name: 'جمال',
          icon: '💄',
          itemCount: '198',
          color: Colors.pinkAccent.shade100,
        ),
        CategoryData(
          id: '9',
          name: 'سيارات',
          icon: '🚗',
          itemCount: '87',
          color: Colors.grey.shade100,
        ),
        CategoryData(
          id: '10',
          name: 'خدمات',
          icon: '🔧',
          itemCount: '143',
          color: Colors.indigo.shade100,
        ),
        CategoryData(
          id: '11',
          name: 'كتب',
          icon: '📚',
          itemCount: '432',
          color: Colors.brown.shade100,
        ),
        CategoryData(
          id: '12',
          name: 'ألعاب',
          icon: '🎮',
          itemCount: '267',
          color: Colors.deepPurple.shade100,
        ),
      ];
    } else {
      return [
        CategoryData(
          id: '1',
          name: 'Grocery',
          icon: '🛒',
          itemCount: '245',
          color: Colors.green.shade100,
        ),
        CategoryData(
          id: '2',
          name: 'Restaurants',
          icon: '🍔',
          itemCount: '128',
          color: Colors.orange.shade100,
        ),
        CategoryData(
          id: '3',
          name: 'Pharmacy',
          icon: '💊',
          itemCount: '89',
          color: Colors.blue.shade100,
        ),
        CategoryData(
          id: '4',
          name: 'Electronics',
          icon: '📱',
          itemCount: '312',
          color: Colors.purple.shade100,
        ),
        CategoryData(
          id: '5',
          name: 'Fashion',
          icon: '👕',
          itemCount: '567',
          color: Colors.pink.shade100,
        ),
        CategoryData(
          id: '6',
          name: 'Home',
          icon: '🏠',
          itemCount: '234',
          color: Colors.teal.shade100,
        ),
        CategoryData(
          id: '7',
          name: 'Sports',
          icon: '⚽',
          itemCount: '156',
          color: Colors.cyan.shade100,
        ),
        CategoryData(
          id: '8',
          name: 'Beauty',
          icon: '💄',
          itemCount: '198',
          color: Colors.pinkAccent.shade100,
        ),
        CategoryData(
          id: '9',
          name: 'Cars',
          icon: '🚗',
          itemCount: '87',
          color: Colors.grey.shade100,
        ),
        CategoryData(
          id: '10',
          name: 'Services',
          icon: '🔧',
          itemCount: '143',
          color: Colors.indigo.shade100,
        ),
        CategoryData(
          id: '11',
          name: 'Books',
          icon: '📚',
          itemCount: '432',
          color: Colors.brown.shade100,
        ),
        CategoryData(
          id: '12',
          name: 'Games',
          icon: '🎮',
          itemCount: '267',
          color: Colors.deepPurple.shade100,
        ),
      ];
    }
  }

  Widget _buildCategoryCard(CategoryData category) {
    return GestureDetector(
      onTap: () {
        // الانتقال إلى شاشة الفئات الفرعية بدلاً من SnackBar
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SubCategoriesScreen(
              isRTL: _isRTL,
              category: CategoryModel(
                id: category.id,
                name: category.name,
                icon: category.icon,
                itemCount: category.itemCount,
                color: category.color,
              ),
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [category.color, category.color.withOpacity(0.5)],
                ),
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: category.color.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  category.icon,
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                category.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                _isRTL
                    ? '${category.itemCount} عنصر'
                    : '${category.itemCount} items',
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.primaryOrange,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// Category Data Model
class CategoryData {
  final String id;
  final String name;
  final String icon;
  final String itemCount;
  final Color color;

  CategoryData({
    required this.id,
    required this.name,
    required this.icon,
    required this.itemCount,
    required this.color,
  });
}
