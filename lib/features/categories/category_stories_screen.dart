import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/route_names.dart';
import '../../core/widgets/app_image.dart';
import '../../core/extensions/num_extensions.dart';
import '../../shared/providers/repository_providers.dart';
import '../../data/models/story_model.dart';

class CategoryStoriesScreen extends ConsumerWidget {
  final String categoryId;
  const CategoryStoriesScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storiesFuture = ref.watch(_categoryStoriesProvider(categoryId));
    final categoryFuture = ref.watch(_categoryNameProvider(categoryId));

    return Scaffold(
      appBar: AppBar(
        title: categoryFuture.when(
          data: (name) => Text(name),
          loading: () => const Text('...'),
          error: (_, _) => const Text('Category'),
        ),
      ),
      body: storiesFuture.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (stories) {
          if (stories.isEmpty) {
            return const Center(child: Text('No stories in this category'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: stories.length,
            itemBuilder: (context, index) {
              final story = stories[index];
              return _StoryTile(
                story: story,
                onTap: () =>
                    context.push('${RouteNames.story}/${story.id}'),
              );
            },
          );
        },
      ),
    );
  }
}

final _categoryStoriesProvider =
    FutureProvider.family<List<StoryModel>, String>((ref, categoryId) {
  return ref
      .read(storyRepositoryProvider)
      .getStoriesByCategory(categoryId);
});

final _categoryNameProvider =
    FutureProvider.family<String, String>((ref, categoryId) async {
  final cat =
      await ref.read(categoryRepositoryProvider).getCategoryById(categoryId);
  return cat.name;
});

class _StoryTile extends StatelessWidget {
  final StoryModel story;
  final VoidCallback? onTap;

  const _StoryTile({required this.story, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: AppImage(
                imageUrl: story.coverImageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    story.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${story.readingTimeSec.readingTime} · ${story.likeCount.compact} likes',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
