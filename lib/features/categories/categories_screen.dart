import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../shared/providers/repository_providers.dart';
import '../../data/models/category_model.dart';

final categoriesProvider = FutureProvider<List<CategoryModel>>((ref) {
  return ref.read(categoryRepositoryProvider).getCategories();
});

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.darkAccent : AppColors.lightAccent;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 4,
              height: 20,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Text('Explore',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
      body: categoriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (categories) => _buildGrid(context, categories),
      ),
    );
  }

  Widget _buildGrid(BuildContext context, List<CategoryModel> categories) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
      children: [
        // First row: 1 large card
        if (categories.isNotEmpty)
          _CategoryCard(
            category: categories[0],
            height: 200,
            onTap: () => context
                .push('${RouteNames.categories}/${categories[0].id}'),
          ),
        const SizedBox(height: 12),

        // Remaining: 2-column grid
        for (int i = 1; i < categories.length; i += 2) ...[
          Row(
            children: [
              Expanded(
                child: _CategoryCard(
                  category: categories[i],
                  height: 150,
                  onTap: () => context.push(
                      '${RouteNames.categories}/${categories[i].id}'),
                ),
              ),
              const SizedBox(width: 12),
              if (i + 1 < categories.length)
                Expanded(
                  child: _CategoryCard(
                    category: categories[i + 1],
                    height: 150,
                    onTap: () => context.push(
                        '${RouteNames.categories}/${categories[i + 1].id}'),
                  ),
                )
              else
                const Expanded(child: SizedBox()),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final double height;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.height,
    required this.onTap,
  });

  IconData _iconFor(String slug) {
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
    final color = AppColors.categoryColor(category.slug);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background image
              AppImage(
                imageUrl: category.imageUrl,
                fit: BoxFit.cover,
              ),
              // Category-colored gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withValues(alpha: 0.3),
                      color.withValues(alpha: 0.85),
                    ],
                  ),
                ),
              ),
              // Content
              Positioned(
                left: 16,
                bottom: 16,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        _iconFor(category.slug),
                        size: 22,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      category.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                        shadows: [
                          Shadow(blurRadius: 12, color: Colors.black26),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Arrow indicator
              Positioned(
                top: 14,
                right: 14,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.arrow_forward_rounded,
                      size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
