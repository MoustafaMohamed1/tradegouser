import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/product_model.dart';
import '../widgets/product_card_list.dart';
import '../widgets/search_filter_chips.dart';

class SearchResultsScreen extends StatefulWidget {
  final bool isRTL;
  final String initialQuery;

  const SearchResultsScreen({
    super.key,
    required this.isRTL,
    required this.initialQuery,
  });

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late TextEditingController _searchController;
  String _selectedFilter = 'الكل';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
  }

  List<ProductModel> _getSearchResults() {
    return [
      ProductModel(
        id: '1',
        name: widget.isRTL ? 'برجر كلاسيك' : 'Classic Burger',
        storeName: 'Burger King',
        price: '25',
        rating: 4.5,
        distance: '1.2',
        imageUrl: '',
      ),
      ProductModel(
        id: '2',
        name: widget.isRTL ? 'بيتزا كبيرة' : 'Large Pizza',
        storeName: 'Pizza Hut',
        price: '45',
        rating: 4.8,
        distance: '2.5',
        imageUrl: '',
      ),
      ProductModel(
        id: '3',
        name: widget.isRTL ? 'شاورما دجاج' : 'Chicken Shawarma',
        storeName: 'Shawarma House',
        price: '18',
        rating: 4.3,
        distance: '0.8',
        imageUrl: '',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final results = _getSearchResults();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            widget.isRTL ? Icons.arrow_forward : Icons.arrow_back,
            color: Colors.black87,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primaryOrange),
          ),
          child: TextField(
            controller: _searchController,
            autofocus: true,
            textDirection: widget.isRTL ? TextDirection.rtl : TextDirection.ltr,
            decoration: InputDecoration(
              hintText: widget.isRTL
                  ? 'ابحث عن منتجات أو خدمات'
                  : 'Search for products or services',
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search, color: AppColors.grayMedium),
              suffixIcon: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => _searchController.clear(),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
            onSubmitted: (value) => setState(() {}),
          ),
        ),
      ),
      body: Column(
        children: [
          SearchFilterChips(
            isRTL: widget.isRTL,
            selectedFilter: _selectedFilter,
            onFilterChanged: (filter) =>
                setState(() => _selectedFilter = filter),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${results.length} ${widget.isRTL ? 'نتيجة' : 'results'}',
                  style: TextStyle(color: AppColors.grayMedium),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, index) =>
                  ProductCardList(product: results[index], isRTL: widget.isRTL),
            ),
          ),
        ],
      ),
    );
  }
}
