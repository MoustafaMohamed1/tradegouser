import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class FilterDialog extends StatefulWidget {
  final bool isRTL;
  final String selectedSort;
  final String selectedPriceRange;
  final String selectedRating;
  final Function(String, String, String) onApply;
  final VoidCallback onReset;

  const FilterDialog({
    super.key,
    required this.isRTL,
    required this.selectedSort,
    required this.selectedPriceRange,
    required this.selectedRating,
    required this.onApply,
    required this.onReset,
  });

  @override
  State<FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends State<FilterDialog> {
  late String _selectedSort;
  late String _selectedPriceRange;
  late String _selectedRating;

  @override
  void initState() {
    super.initState();
    _selectedSort = widget.selectedSort;
    _selectedPriceRange = widget.selectedPriceRange;
    _selectedRating = widget.selectedRating;
  }

  @override
  Widget build(BuildContext context) {
    final sortOptions = widget.isRTL
        ? [
            'الأكثر شهرة',
            'الأقل سعراً',
            'الأعلى سعراً',
            'الأعلى تقييماً',
            'الأقرب مسافة',
          ]
        : [
            'Most Popular',
            'Price: Low to High',
            'Price: High to Low',
            'Highest Rated',
            'Nearest Distance',
          ];

    final priceRanges = widget.isRTL
        ? [
            'الكل',
            'أقل من 20 ر.س',
            '20 - 50 ر.س',
            '50 - 100 ر.س',
            'أكثر من 100 ر.س',
          ]
        : [
            'All',
            'Under 20 SAR',
            '20 - 50 SAR',
            '50 - 100 SAR',
            'Over 100 SAR',
          ];

    final ratings = widget.isRTL
        ? ['الكل', '4.5 فما فوق', '4.0 فما فوق', '3.5 فما فوق', '3.0 فما فوق']
        : ['All', '4.5 & above', '4.0 & above', '3.5 & above', '3.0 & above'];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.isRTL ? 'ترتيب وتصفية' : 'Sort & Filter',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _selectedSort = widget.isRTL
                            ? 'الأكثر شهرة'
                            : 'Most Popular';
                        _selectedPriceRange = 'الكل';
                        _selectedRating = 'الكل';
                      });
                      widget.onReset();
                      Navigator.pop(context);
                    },
                    child: Text(
                      widget.isRTL ? 'إعادة تعيين' : 'Reset',
                      style: TextStyle(
                        color: AppColors.primaryOrange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Sort Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.isRTL ? 'ترتيب حسب' : 'Sort By',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: sortOptions.map((option) {
                      final isSelected = _selectedSort == option;
                      return FilterChip(
                        label: Text(option),
                        selected: isSelected,
                        onSelected: (_) =>
                            setState(() => _selectedSort = option),
                        backgroundColor: Colors.grey.shade100,
                        selectedColor: AppColors.primaryOrange.withOpacity(0.1),
                        checkmarkColor: AppColors.primaryOrange,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? AppColors.primaryOrange
                              : Colors.grey.shade700,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                        side: BorderSide.none,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Price Range Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.isRTL ? 'السعر' : 'Price Range',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: priceRanges.map((range) {
                      final isSelected = _selectedPriceRange == range;
                      return FilterChip(
                        label: Text(range),
                        selected: isSelected,
                        onSelected: (_) =>
                            setState(() => _selectedPriceRange = range),
                        backgroundColor: Colors.grey.shade100,
                        selectedColor: AppColors.primaryOrange.withOpacity(0.1),
                        checkmarkColor: AppColors.primaryOrange,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? AppColors.primaryOrange
                              : Colors.grey.shade700,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                        side: BorderSide.none,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Rating Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.isRTL ? 'التقييم' : 'Rating',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: ratings.map((rating) {
                      final isSelected = _selectedRating == rating;
                      return FilterChip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (rating != (widget.isRTL ? 'الكل' : 'All'))
                              const Icon(
                                Icons.star,
                                size: 14,
                                color: Colors.amber,
                              ),
                            const SizedBox(width: 4),
                            Text(rating),
                          ],
                        ),
                        selected: isSelected,
                        onSelected: (_) =>
                            setState(() => _selectedRating = rating),
                        backgroundColor: Colors.grey.shade100,
                        selectedColor: AppColors.primaryOrange.withOpacity(0.1),
                        checkmarkColor: AppColors.primaryOrange,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? AppColors.primaryOrange
                              : Colors.grey.shade700,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                        side: BorderSide.none,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Apply Button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    widget.onApply(
                      _selectedSort,
                      _selectedPriceRange,
                      _selectedRating,
                    );
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    widget.isRTL ? 'تطبيق' : 'Apply Filters',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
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
