import 'package:flutter/material.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../data/models/category_model.dart';

class CategoryStrip extends StatelessWidget {
  final List<CategoryModel> categories;
  final String? selectedCategoryId;
  final ValueChanged<String?> onCategorySelected;

  const CategoryStrip({
    super.key,
    required this.categories,
    this.selectedCategoryId,
    required this.onCategorySelected,
  });

  IconData _iconForCategory(String slug) {
    return switch (slug) {
      'hotels' => Icons.hotel,
      'restaurants' => Icons.restaurant,
      'fashion' => Icons.checkroom,
      'wellness' => Icons.spa,
      'travel' => Icons.flight,
      'food' => Icons.lunch_dining,
      'health' => Icons.favorite,
      'tech' => Icons.devices,
      _ => Icons.category,
    };
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return CategoryChip(
              label: 'All',
              isSelected: selectedCategoryId == null,
              onTap: () => onCategorySelected(null),
              icon: Icons.grid_view_rounded,
            );
          }
          final category = categories[index - 1];
          return CategoryChip(
            label: category.name,
            slug: category.slug,
            isSelected: selectedCategoryId == category.id,
            onTap: () => onCategorySelected(category.id),
            icon: _iconForCategory(category.slug),
          );
        },
      ),
    );
  }
}
