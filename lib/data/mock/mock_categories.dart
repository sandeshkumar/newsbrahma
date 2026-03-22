import '../models/category_model.dart';

class MockCategories {
  MockCategories._();

  static final all = <CategoryModel>[
    const CategoryModel(
      id: 'cat-1',
      name: 'Hotels',
      slug: 'hotels',
      icon: 'hotel',
      color: '#B8860B',
      imageUrl:
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=600',
      position: 0,
    ),
    const CategoryModel(
      id: 'cat-2',
      name: 'Restaurants',
      slug: 'restaurants',
      icon: 'restaurant',
      color: '#E85D04',
      imageUrl:
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=600',
      position: 1,
    ),
    const CategoryModel(
      id: 'cat-3',
      name: 'Fashion',
      slug: 'fashion',
      icon: 'checkroom',
      color: '#7C3AED',
      imageUrl:
          'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=600',
      position: 2,
    ),
    const CategoryModel(
      id: 'cat-4',
      name: 'Wellness',
      slug: 'wellness',
      icon: 'spa',
      color: '#0EA5E9',
      imageUrl:
          'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=600',
      position: 3,
    ),
    const CategoryModel(
      id: 'cat-5',
      name: 'Travel',
      slug: 'travel',
      icon: 'flight',
      color: '#059669',
      imageUrl:
          'https://images.unsplash.com/photo-1488646953014-85cb44e25828?w=600',
      position: 4,
    ),
    const CategoryModel(
      id: 'cat-6',
      name: 'Food',
      slug: 'food',
      icon: 'lunch_dining',
      color: '#E85D04',
      imageUrl:
          'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600',
      position: 5,
    ),
    const CategoryModel(
      id: 'cat-7',
      name: 'Health',
      slug: 'health',
      icon: 'favorite',
      color: '#10B981',
      imageUrl:
          'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=600',
      position: 6,
    ),
    const CategoryModel(
      id: 'cat-8',
      name: 'Tech',
      slug: 'tech',
      icon: 'devices',
      color: '#3B82F6',
      imageUrl:
          'https://images.unsplash.com/photo-1518770660439-4636190af475?w=600',
      position: 7,
    ),
  ];
}
