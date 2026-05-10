import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../screens/search_results_screen.dart';

class LocationSearchBar extends StatelessWidget {
  final bool isRTL;

  const LocationSearchBar({super.key, required this.isRTL});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.location_on, color: AppColors.primaryOrange, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isRTL
                        ? 'الرياض، المملكة العربية السعودية'
                        : 'Riyadh, Saudi Arabia',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isRTL
                        ? 'نعرض المتاح بالقرب منك الآن'
                        : 'Showing what\'s available near you',
                    style: TextStyle(fontSize: 12, color: AppColors.grayMedium),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.grayBackground,
            borderRadius: BorderRadius.circular(16),
          ),
          child: TextField(
            textAlign: isRTL ? TextAlign.right : TextAlign.left,
            textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
            onSubmitted: (value) {
              if (value.trim().isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SearchResultsScreen(isRTL: isRTL, initialQuery: value),
                  ),
                );
              }
            },
            decoration: InputDecoration(
              hintText: isRTL ? AppStrings.searchHint : AppStrings.searchHintEn,
              hintStyle: TextStyle(color: AppColors.grayMedium, fontSize: 14),
              prefixIcon: isRTL
                  ? null
                  : const Icon(Icons.search, color: AppColors.grayMedium),
              suffixIcon: isRTL
                  ? const Icon(Icons.search, color: AppColors.grayMedium)
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}
