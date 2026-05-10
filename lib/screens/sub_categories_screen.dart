import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/constants/app_colors.dart';
import '../models/category_model.dart';
import '../models/sub_category_model.dart';
import '../widgets/home/bottom_nav_bar.dart';
import '../widgets/sub_category_card.dart';
import 'product_listing_screen.dart';

class SubCategoriesScreen extends StatefulWidget {
  final bool isRTL;
  final CategoryModel category;

  const SubCategoriesScreen({
    super.key,
    required this.isRTL,
    required this.category,
  });

  @override
  State<SubCategoriesScreen> createState() => _SubCategoriesScreenState();
}

class _SubCategoriesScreenState extends State<SubCategoriesScreen> {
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

  List<SubCategoryModel> _getSubCategories() {
    final categoryName = widget.category.name;

    if (categoryName == 'مطاعم' || categoryName == 'Restaurants') {
      return [
        SubCategoryModel(
          id: '1',
          name: _isRTL ? 'بيتزا' : 'Pizza',
          icon: '🍕',
          itemCount: '24',
          description: _isRTL
              ? 'أشهى البيتزا الطازجة'
              : 'Fresh delicious pizza',
        ),
        SubCategoryModel(
          id: '2',
          name: _isRTL ? 'برجر' : 'Burger',
          icon: '🍔',
          itemCount: '32',
          description: _isRTL ? 'برجر لحم طازج' : 'Fresh beef burgers',
        ),
        SubCategoryModel(
          id: '3',
          name: _isRTL ? 'شاورما' : 'Shawarma',
          icon: '🌯',
          itemCount: '18',
          description: _isRTL ? 'شاورما دجاج ولحم' : 'Chicken & meat shawarma',
        ),
        SubCategoryModel(
          id: '4',
          name: _isRTL ? 'مشروبات' : 'Drinks',
          icon: '🥤',
          itemCount: '45',
          description: _isRTL ? 'مشروبات غازية وعصائر' : 'Soft drinks & juices',
        ),
        SubCategoryModel(
          id: '5',
          name: _isRTL ? 'حلويات' : 'Desserts',
          icon: '🍰',
          itemCount: '28',
          description: _isRTL
              ? 'حلويات شرقية وغربية'
              : 'Eastern & western desserts',
        ),
        SubCategoryModel(
          id: '6',
          name: _isRTL ? 'وجبات سريعة' : 'Fast Food',
          icon: '🍟',
          itemCount: '36',
          description: _isRTL ? 'وجبات سريعة متنوعة' : 'Variety of fast food',
        ),
      ];
    } else if (categoryName == 'صيدلية' || categoryName == 'Pharmacy') {
      return [
        SubCategoryModel(
          id: '1',
          name: _isRTL ? 'أدوية' : 'Medicines',
          icon: '💊',
          itemCount: '156',
          description: _isRTL ? 'أدوية موصوفة وأخرى' : 'Prescription & OTC',
        ),
        SubCategoryModel(
          id: '2',
          name: _isRTL ? 'مكملات غذائية' : 'Supplements',
          icon: '💪',
          itemCount: '89',
          description: _isRTL ? 'فيتامينات ومكملات' : 'Vitamins & supplements',
        ),
        SubCategoryModel(
          id: '3',
          name: _isRTL ? 'عناية بالبشرة' : 'Skin Care',
          icon: '🧴',
          itemCount: '234',
          description: _isRTL
              ? 'كريمات ومنتجات بشرة'
              : 'Creams & skin products',
        ),
        SubCategoryModel(
          id: '4',
          name: _isRTL ? 'عناية بالشعر' : 'Hair Care',
          icon: '💇',
          itemCount: '178',
          description: _isRTL ? 'شامبو وزيوت' : 'Shampoos & oils',
        ),
      ];
    } else {
      return [
        SubCategoryModel(
          id: '1',
          name: _isRTL ? 'الكل' : 'All',
          icon: '📦',
          itemCount: '245',
          description: _isRTL ? 'جميع المنتجات' : 'All products',
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: _isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: AppColors.darkBlue,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              _isRTL ? Icons.arrow_forward : Icons.arrow_back,
              color: Colors.white,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            widget.category.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: Column(
          children: [
            _buildHeaderCard(),
            Expanded(child: _buildSubCategoriesGrid()),
          ],
        ),
        bottomNavigationBar: BottomNavBar(
          selectedItem: NavItem.home,
          onItemTapped: (item) {
            if (item == NavItem.home) Navigator.pop(context);
          },
          cartItemCount: 6,
          isRTL: _isRTL,
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryOrange.withOpacity(0.1), Colors.white],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.category.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.isRTL
                      ? 'اطلب من أفضل ${widget.category.name} في مدينتك'
                      : 'Order from the best ${widget.category.name} in your city',
                  style: TextStyle(fontSize: 14, color: AppColors.grayMedium),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _isRTL
                        ? '${_getTotalItems()} عنصر'
                        : '${_getTotalItems()} items',
                    style: TextStyle(
                      color: AppColors.primaryOrange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(40),
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10),
              ],
            ),
            child: Center(
              child: Text(
                widget.category.icon,
                style: const TextStyle(fontSize: 45),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubCategoriesGrid() {
    final subCategories = _getSubCategories();

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: subCategories.length,
      itemBuilder: (context, index) {
        return SubCategoryCard(
          subCategory: subCategories[index],
          isRTL: _isRTL,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductListingScreen(
                  isRTL: _isRTL,
                  category: widget.category,
                  subCategory: subCategories[index],
                ),
              ),
            );
          },
        );
      },
    );
  }

  int _getTotalItems() {
    return _getSubCategories().fold(
      0,
      (sum, item) => sum + (int.tryParse(item.itemCount) ?? 0),
    );
  }
}
