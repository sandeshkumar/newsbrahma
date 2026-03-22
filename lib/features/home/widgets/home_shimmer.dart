import 'package:flutter/material.dart';
import '../../../core/widgets/shimmer_loading.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          // Hero shimmer
          const ShimmerLoading(height: 280),
          const SizedBox(height: 16),
          // Category strip shimmer
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 6,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, _) => ShimmerLoading(
                width: 80,
                height: 36,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Card shimmers
          ...List.generate(4, (_) {
            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: [
                  ShimmerLoading(
                    width: 88,
                    height: 88,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        ShimmerText(width: 60, height: 10),
                        SizedBox(height: 8),
                        ShimmerText(width: double.infinity, height: 14),
                        SizedBox(height: 4),
                        ShimmerText(width: 180, height: 14),
                        SizedBox(height: 8),
                        ShimmerText(width: 100, height: 10),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
