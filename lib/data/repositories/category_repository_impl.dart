import '../../domain/repositories/category_repository.dart';
import '../../data/models/category_model.dart';
import '../mock/mock_categories.dart';

class MockCategoryRepository implements CategoryRepository {
  @override
  Future<List<CategoryModel>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockCategories.all;
  }

  @override
  Future<CategoryModel> getCategoryById(String id) async {
    return MockCategories.all.firstWhere((c) => c.id == id);
  }

  @override
  Future<CategoryModel> getCategoryBySlug(String slug) async {
    return MockCategories.all.firstWhere((c) => c.slug == slug);
  }
}
