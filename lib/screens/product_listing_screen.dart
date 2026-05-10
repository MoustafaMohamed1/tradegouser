import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/category_model.dart';
import '../models/sub_category_model.dart';
import '../models/product_model.dart';
import '../widgets/product_card_grid.dart';
import '../widgets/product_card_list.dart';
import '../widgets/filter_dialog.dart';

class ProductListingScreen extends StatefulWidget {
  final bool isRTL;
  final CategoryModel category;
  final SubCategoryModel subCategory;

  const ProductListingScreen({
    super.key,
    required this.isRTL,
    required this.category,
    required this.subCategory,
  });

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  bool _isGridView = true;
  String _selectedSort = 'الأكثر شهرة';
  String _selectedPriceRange = 'الكل';
  String _selectedRating = 'الكل';

  List<ProductModel> _getProducts() {
    return [
      ProductModel(
        id: '1',
        name: widget.isRTL ? 'برجر كلاسيك' : 'Classic Burger',
        storeName: widget.isRTL ? 'برجر كينغ' : 'Burger King',
        price: '25',
        rating: 4.5,
        distance: '1.2',
        imageUrl: '',
        badge: widget.isRTL ? 'الأكثر مبيعاً' : 'Best Seller',
      ),
      ProductModel(
        id: '2',
        name: widget.isRTL ? 'برجر دبل' : 'Double Burger',
        storeName: widget.isRTL ? 'ماكدونالدز' : "McDonald's",
        price: '35',
        rating: 4.7,
        distance: '2.5',
        imageUrl: '',
        badge: null,
      ),
      ProductModel(
        id: '3',
        name: widget.isRTL ? 'برجر جبن' : 'Cheese Burger',
        storeName: widget.isRTL ? 'هارديز' : "Hardee's",
        price: '28',
        rating: 4.3,
        distance: '3.0',
        imageUrl: '',
        badge: widget.isRTL ? 'خصم 20%' : '20% Off',
      ),
      ProductModel(
        id: '4',
        name: widget.isRTL ? 'برجر حار' : 'Spicy Burger',
        storeName: widget.isRTL ? 'كنتاكي' : 'KFC',
        price: '30',
        rating: 4.4,
        distance: '1.8',
        imageUrl: '',
        badge: null,
      ),
    ];
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterDialog(
        isRTL: widget.isRTL,
        selectedSort: _selectedSort,
        selectedPriceRange: _selectedPriceRange,
        selectedRating: _selectedRating,
        onApply: (sort, priceRange, rating) {
          setState(() {
            _selectedSort = sort;
            _selectedPriceRange = priceRange;
            _selectedRating = rating;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.isRTL ? 'تم تطبيق الفلاتر' : 'Filters applied',
              ),
              duration: const Duration(seconds: 1),
            ),
          );
        },
        onReset: () {
          setState(() {
            _selectedSort = widget.isRTL ? 'الأكثر شهرة' : 'Most Popular';
            _selectedPriceRange = 'الكل';
            _selectedRating = 'الكل';
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = _getProducts();

    return Scaffold(
      backgroundColor: Colors.white,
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
          widget.subCategory.name,
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: _showFilterDialog,
            child: Row(
              children: [
                Icon(
                  Icons.filter_list,
                  color: AppColors.primaryOrange,
                  size: 20,
                ),
                const SizedBox(width: 4),
                Text(
                  widget.isRTL ? 'فلاتر' : 'Filter',
                  style: TextStyle(
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildViewToggle(),
          Expanded(
            child: _isGridView
                ? GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.65,
                        ),
                    itemCount: products.length,
                    itemBuilder: (context, index) => ProductCardGrid(
                      product: products[index],
                      isRTL: widget.isRTL,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: products.length,
                    itemBuilder: (context, index) => ProductCardList(
                      product: products[index],
                      isRTL: widget.isRTL,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                _buildToggleButton(Icons.grid_view, true),
                _buildToggleButton(Icons.list, false),
              ],
            ),
          ),
          const Spacer(),
          // عرض معلومات الفلاتر المطبقة
          if (_selectedSort !=
                  (widget.isRTL ? 'الأكثر شهرة' : 'Most Popular') ||
              _selectedPriceRange != 'الكل' ||
              _selectedRating != 'الكل')
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                widget.isRTL ? 'فلاتر مطبقة' : 'Filters applied',
                style: TextStyle(fontSize: 10, color: AppColors.primaryOrange),
              ),
            ),
          const SizedBox(width: 8),
          Text(
            '${_getProducts().length} ${widget.isRTL ? 'نتيجة' : 'results'}',
            style: TextStyle(color: AppColors.grayMedium, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton(IconData icon, bool isGrid) {
    final isActive = (isGrid && _isGridView) || (!isGrid && !_isGridView);
    return GestureDetector(
      onTap: () => setState(() => _isGridView = isGrid),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primaryOrange.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isActive ? AppColors.primaryOrange : AppColors.grayMedium,
          size: 20,
        ),
      ),
    );
  }
}
