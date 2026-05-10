import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tradegouser/provider/cart_provider.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../widgets/home/bottom_nav_bar.dart';
import 'product_details_screen.dart';

class CategoryProductsScreen extends StatefulWidget {
  final bool isRTL;
  final String categoryName;
  final String categoryIcon;

  const CategoryProductsScreen({
    super.key,
    required this.isRTL,
    required this.categoryName,
    required this.categoryIcon,
  });

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen> {
  late bool _isRTL;
  String _sortBy = 'default';
  bool _isGridView = true;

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

  List<ProductItem> _getCategoryProducts() {
    final Map<String, List<ProductItem>> categoryProducts = {
      'بقالة': [
        ProductItem(
          id: 'g1',
          name: 'أرز بسمتي',
          price: '35',
          rating: 4.5,
          deliveryTime: '15-20',
          storeName: 'سوق المزرعة',
          badge: 'خصم 10%',
        ),
        ProductItem(
          id: 'g2',
          name: 'زيت زيتون',
          price: '45',
          rating: 4.8,
          deliveryTime: '10-15',
          storeName: 'سوق المزرعة',
          badge: 'أفضل قيمة',
        ),
        ProductItem(
          id: 'g3',
          name: 'سكر أبيض',
          price: '12',
          rating: 4.3,
          deliveryTime: '10-15',
          storeName: 'سوق المزرعة',
        ),
        ProductItem(
          id: 'g4',
          name: 'حليب طازج',
          price: '8',
          rating: 4.6,
          deliveryTime: '5-10',
          storeName: 'سوق المزرعة',
        ),
        ProductItem(
          id: 'g5',
          name: 'دقيق أبيض',
          price: '15',
          rating: 4.4,
          deliveryTime: '10-15',
          storeName: 'سوق المزرعة',
        ),
      ],
      'مطاعم': [
        ProductItem(
          id: 'r1',
          name: 'شاورما دجاج',
          price: '25',
          rating: 4.7,
          deliveryTime: '25-35',
          storeName: 'مطعم الشاورما',
          badge: 'الأكثر طلباً',
        ),
        ProductItem(
          id: 'r2',
          name: 'بيتزا كبيرة',
          price: '45',
          rating: 4.9,
          deliveryTime: '30-45',
          storeName: 'بيتزا هت',
          badge: 'عرض خاص',
        ),
        ProductItem(
          id: 'r3',
          name: 'برجر لحم',
          price: '30',
          rating: 4.6,
          deliveryTime: '20-30',
          storeName: 'برجر كينغ',
        ),
        ProductItem(
          id: 'r4',
          name: 'وجبة عائلية',
          price: '80',
          rating: 4.8,
          deliveryTime: '35-45',
          storeName: 'كنتاكي',
          badge: 'أفضل قيمة',
        ),
      ],
      'صيدلية': [
        ProductItem(
          id: 'p1',
          name: 'بانادول',
          price: '15',
          rating: 4.8,
          deliveryTime: '15-20',
          storeName: 'صيدلية النهدي',
          badge: 'الرائج',
        ),
        ProductItem(
          id: 'p2',
          name: 'فيتامين سي',
          price: '45',
          rating: 4.7,
          deliveryTime: '10-15',
          storeName: 'صيدلية النهدي',
        ),
        ProductItem(
          id: 'p3',
          name: 'ماسك طبي',
          price: '12',
          rating: 4.5,
          deliveryTime: '10-15',
          storeName: 'صيدلية الدواء',
        ),
      ],
      'إلكترونيات': [
        ProductItem(
          id: 'e1',
          name: 'سماعات بلوتوث',
          price: '120',
          rating: 4.6,
          deliveryTime: '20-30',
          storeName: 'جرير',
          badge: 'عرض خاص',
        ),
        ProductItem(
          id: 'e2',
          name: 'شاحن سريع',
          price: '45',
          rating: 4.4,
          deliveryTime: '15-20',
          storeName: 'جرير',
        ),
        ProductItem(
          id: 'e3',
          name: 'بطارية خارجية',
          price: '89',
          rating: 4.7,
          deliveryTime: '20-25',
          storeName: 'إكسترا',
        ),
      ],
      'أزياء': [
        ProductItem(
          id: 'f1',
          name: 'تي شيرت قطني',
          price: '55',
          rating: 4.5,
          deliveryTime: '30-40',
          storeName: 'نمشي',
          badge: 'توصيل مجاني',
        ),
        ProductItem(
          id: 'f2',
          name: 'بنطلون جينز',
          price: '120',
          rating: 4.6,
          deliveryTime: '35-45',
          storeName: 'نمشي',
        ),
      ],
      'منزل': [
        ProductItem(
          id: 'h1',
          name: 'طقم أواني',
          price: '150',
          rating: 4.7,
          deliveryTime: '40-50',
          storeName: 'ساكو',
          badge: 'الأكثر مبيعاً',
        ),
        ProductItem(
          id: 'h2',
          name: 'مفارش سرير',
          price: '89',
          rating: 4.5,
          deliveryTime: '30-40',
          storeName: 'ساكو',
        ),
      ],
      'رياضة': [
        ProductItem(
          id: 's1',
          name: 'حذاء رياضي',
          price: '180',
          rating: 4.8,
          deliveryTime: '35-45',
          storeName: 'جو سبورت',
          badge: 'عرض خاص',
        ),
        ProductItem(
          id: 's2',
          name: 'قميص رياضي',
          price: '65',
          rating: 4.4,
          deliveryTime: '25-30',
          storeName: 'جو سبورت',
        ),
      ],
      'جمال': [
        ProductItem(
          id: 'b1',
          name: 'أحمر شفاه',
          price: '35',
          rating: 4.6,
          deliveryTime: '15-20',
          storeName: 'نون',
        ),
        ProductItem(
          id: 'b2',
          name: 'كريم ترطيب',
          price: '65',
          rating: 4.7,
          deliveryTime: '20-25',
          storeName: 'نون',
          badge: 'الأكثر طلباً',
        ),
      ],
    };

    return categoryProducts[widget.categoryName] ?? [];
  }

  List<ProductItem> _getSortedProducts() {
    List<ProductItem> products = _getCategoryProducts();
    switch (_sortBy) {
      case 'price_asc':
        products.sort(
          (a, b) => double.parse(a.price).compareTo(double.parse(b.price)),
        );
        break;
      case 'price_desc':
        products.sort(
          (a, b) => double.parse(b.price).compareTo(double.parse(a.price)),
        );
        break;
      case 'rating':
        products.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }
    return products;
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final products = _getSortedProducts();

    return Directionality(
      textDirection: _isRTL ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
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
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.categoryIcon, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 8),
              Text(
                widget.categoryName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          centerTitle: true,
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.sort, color: Colors.white),
              onSelected: (value) => setState(() => _sortBy = value),
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'default', child: Text('الافتراضي')),
                const PopupMenuItem(
                  value: 'price_asc',
                  child: Text('السعر: من الأقل للأعلى'),
                ),
                const PopupMenuItem(
                  value: 'price_desc',
                  child: Text('السعر: من الأعلى للأقل'),
                ),
                const PopupMenuItem(value: 'rating', child: Text('التقييم')),
              ],
            ),
          ],
        ),
        body: Column(
          children: [
            _buildHeader(products.length),
            Expanded(
              child: products.isEmpty
                  ? _buildEmptyState()
                  : _isGridView
                  ? GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.7,
                          ),
                      itemCount: products.length,
                      itemBuilder: (context, index) =>
                          _buildGridCard(products[index], cartProvider),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: products.length,
                      itemBuilder: (context, index) =>
                          _buildListCard(products[index], cartProvider),
                    ),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavBar(
          selectedItem: NavItem.home,
          onItemTapped: (item) {},
          cartItemCount: cartProvider.itemCount,
          isRTL: _isRTL,
        ),
      ),
    );
  }

  Widget _buildHeader(int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$count ${_isRTL ? 'منتج' : 'products'}',
            style: TextStyle(color: AppColors.grayMedium, fontSize: 14),
          ),
          Row(
            children: [
              Icon(
                Icons.grid_view,
                size: 20,
                color: _isGridView
                    ? AppColors.primaryOrange
                    : AppColors.grayMedium,
              ),
              Switch(
                value: _isGridView,
                onChanged: (v) => setState(() => _isGridView = v),
                activeColor: AppColors.primaryOrange,
              ),
              Icon(
                Icons.list,
                size: 20,
                color: !_isGridView
                    ? AppColors.primaryOrange
                    : AppColors.grayMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGridCard(ProductItem product, CartProvider cartProvider) {
    return GestureDetector(
      onTap: () => _goToProductDetails(product),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Container(
              height: 110,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.extraLightOrange,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      Icons.shopping_bag,
                      size: 45,
                      color: AppColors.primaryOrange.withOpacity(0.3),
                    ),
                  ),
                  if (product.badge != null)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          product.badge!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Details
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product.storeName,
                    style: TextStyle(fontSize: 10, color: AppColors.grayMedium),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, size: 10, color: Colors.amber),
                      const SizedBox(width: 2),
                      Text(
                        product.rating.toString(),
                        style: const TextStyle(fontSize: 10),
                      ),
                      const Spacer(),
                      Text(
                        '${product.price} ${_isRTL ? 'ر.س' : 'SAR'}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryOrange,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 9,
                        color: AppColors.grayMedium,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${product.deliveryTime} ${_isRTL ? 'دقيقة' : 'min'}',
                        style: TextStyle(
                          fontSize: 9,
                          color: AppColors.grayMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    height: 26,
                    child: ElevatedButton(
                      onPressed: () => _addToCart(product, cartProvider),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: Text(
                        _isRTL ? 'أضف للسلة' : 'Add',
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListCard(ProductItem product, CartProvider cartProvider) {
    return GestureDetector(
      onTap: () => _goToProductDetails(product),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: AppColors.extraLightOrange,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  Icons.shopping_bag,
                  size: 35,
                  color: AppColors.primaryOrange.withOpacity(0.3),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    product.storeName,
                    style: TextStyle(fontSize: 11, color: AppColors.grayMedium),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, size: 12, color: Colors.amber),
                      const SizedBox(width: 2),
                      Text(
                        product.rating.toString(),
                        style: const TextStyle(fontSize: 11),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        Icons.access_time,
                        size: 11,
                        color: AppColors.grayMedium,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${product.deliveryTime} ${_isRTL ? 'دقيقة' : 'min'}',
                        style: const TextStyle(fontSize: 11),
                      ),
                      const Spacer(),
                      Text(
                        '${product.price} ${_isRTL ? 'ر.س' : 'SAR'}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryOrange,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart, size: 22),
                        color: AppColors.primaryOrange,
                        onPressed: () => _addToCart(product, cartProvider),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addToCart(ProductItem product, CartProvider cartProvider) {
    cartProvider.addItem(
      CartItem(
        id: product.id,
        name: product.name,
        price: product.price,
        image: '',
        storeName: product.storeName,
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isRTL ? 'تمت الإضافة للسلة' : 'Added to cart'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _goToProductDetails(ProductItem product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsScreen(
          isRTL: _isRTL,
          productId: product.id,
          productName: product.name,
          productPrice: product.price,
          productRating: product.rating,
          productStore: product.storeName,
          productImage: '',
          productBadge: product.badge,
          deliveryTime: product.deliveryTime,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.category, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            _isRTL
                ? 'لا توجد منتجات في هذه الفئة'
                : 'No products in this category',
            style: TextStyle(fontSize: 18, color: AppColors.grayMedium),
          ),
        ],
      ),
    );
  }
}

class ProductItem {
  final String id;
  final String name;
  final String price;
  final double rating;
  final String deliveryTime;
  final String storeName;
  final String? badge;
  ProductItem({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.deliveryTime,
    required this.storeName,
    this.badge,
  });
}
