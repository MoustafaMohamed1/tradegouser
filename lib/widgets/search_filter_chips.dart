import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class SearchFilterChips extends StatelessWidget {
  final bool isRTL;
  final String selectedFilter;
  final Function(String) onFilterChanged;

  const SearchFilterChips({
    super.key,
    required this.isRTL,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    final filters = isRTL
        ? ['الكل', 'منتجات', 'خدمات', 'متاجر']
        : ['All', 'Products', 'Services', 'Stores'];

    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = filter == selectedFilter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (_) => onFilterChanged(filter),
              backgroundColor: Colors.white,
              selectedColor: AppColors.primaryOrange,
              checkmarkColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.grayMedium,
              ),
              side: BorderSide(
                color: isSelected
                    ? AppColors.primaryOrange
                    : Colors.grey.shade300,
              ),
              shape: StadiumBorder(
                side: BorderSide(
                  color: isSelected
                      ? AppColors.primaryOrange
                      : Colors.grey.shade300,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
