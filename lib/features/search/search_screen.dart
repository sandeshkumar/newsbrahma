import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/debouncer.dart';
import '../../core/widgets/app_image.dart';
import '../../core/extensions/num_extensions.dart';
import '../../shared/providers/repository_providers.dart';
import '../../data/models/story_model.dart';

final _searchQueryProvider = StateProvider<String>((ref) => '');

final _searchResultsProvider = FutureProvider<List<StoryModel>>((ref) {
  final query = ref.watch(_searchQueryProvider);
  if (query.isEmpty) return Future.value([]);
  return ref.read(searchRepositoryProvider).search(query);
});

final _trendingSearchesProvider = FutureProvider<List<String>>((ref) {
  return ref.read(searchRepositoryProvider).getTrendingSearches();
});

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchController = TextEditingController();
  final _debouncer = Debouncer();

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debouncer.run(() {
      ref.read(_searchQueryProvider.notifier).state = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(_searchQueryProvider);
    final results = ref.watch(_searchResultsProvider);
    final trending = ref.watch(_trendingSearchesProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.darkAccent : AppColors.lightAccent;

    return Scaffold(
      appBar: AppBar(
        title: Text('Search',
            style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search stories, categories...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(_searchQueryProvider.notifier).state = '';
                        },
                      )
                    : null,
              ),
            ),
          ),

          Expanded(
            child: query.isEmpty
                ? _buildTrendingChips(context, trending, accent)
                : _buildResults(context, results),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingChips(
      BuildContext context, AsyncValue<List<String>> trending, Color accent) {
    return trending.when(
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
      data: (searches) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Trending Searches',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: searches.map((search) {
                return ActionChip(
                  label: Text(search),
                  avatar: Icon(Icons.trending_up, size: 16, color: accent),
                  onPressed: () {
                    _searchController.text = search;
                    ref.read(_searchQueryProvider.notifier).state = search;
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResults(
      BuildContext context, AsyncValue<List<StoryModel>> results) {
    return results.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (stories) {
        if (stories.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.search_off, size: 48,
                    color: Theme.of(context).colorScheme.onSurfaceVariant),
                const SizedBox(height: 12),
                Text('No results found',
                    style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: stories.length,
          itemBuilder: (context, index) {
            final story = stories[index];
            return ListTile(
              onTap: () =>
                  context.push('${RouteNames.story}/${story.id}'),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: AppImage(
                  imageUrl: story.coverImageUrl,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                story.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              subtitle: Text(
                story.readingTimeSec.readingTime,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            );
          },
        );
      },
    );
  }
}
