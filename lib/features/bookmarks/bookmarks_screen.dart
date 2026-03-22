import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/route_names.dart';
import '../../core/widgets/app_image.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/extensions/num_extensions.dart';
import '../../shared/providers/repository_providers.dart';
import '../../data/models/bookmark_model.dart';
import '../../data/models/story_model.dart';

final _bookmarksProvider =
    FutureProvider<List<BookmarkModel>>((ref) {
  return ref.read(bookmarkRepositoryProvider).getBookmarks('user-1');
});

class BookmarksScreen extends ConsumerWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarksAsync = ref.watch(_bookmarksProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Bookmarks',
            style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: bookmarksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (bookmarks) {
          if (bookmarks.isEmpty) {
            return const EmptyState(
              icon: Icons.bookmark_outline,
              title: 'No bookmarks yet',
              subtitle:
                  'Stories you bookmark will appear here for easy access.',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bookmarks.length,
            itemBuilder: (context, index) {
              final bookmark = bookmarks[index];
              return _BookmarkTile(
                bookmark: bookmark,
                ref: ref,
                onTap: () => context
                    .push('${RouteNames.story}/${bookmark.storyId}'),
              );
            },
          );
        },
      ),
    );
  }
}

class _BookmarkTile extends StatelessWidget {
  final BookmarkModel bookmark;
  final WidgetRef ref;
  final VoidCallback? onTap;

  const _BookmarkTile({
    required this.bookmark,
    required this.ref,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<StoryModel>(
      future:
          ref.read(storyRepositoryProvider).getStoryById(bookmark.storyId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox(height: 80);
        }
        final story = snapshot.data!;

        return Dismissible(
          key: ValueKey(bookmark.id),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.delete, color: Colors.red),
          ),
          onDismissed: (_) {
            ref
                .read(bookmarkRepositoryProvider)
                .removeBookmark('user-1', bookmark.storyId);
            ref.invalidate(_bookmarksProvider);
          },
          child: GestureDetector(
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
                      width: 72,
                      height: 72,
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
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              story.readingTimeSec.readingTime,
                              style:
                                  Theme.of(context).textTheme.labelMedium,
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                bookmark.collectionName,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.bookmark, size: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
