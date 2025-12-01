import 'package:dio/dio.dart';
import '../models/category_model.dart';
import '../services/local_storage_service.dart';

class CategoryRepository {
  static const String apiBaseUrl = "http://192.168.1.115:3000/categories";

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: apiBaseUrl,
      connectTimeout: const Duration(seconds: 7),
      receiveTimeout: const Duration(seconds: 7),
      sendTimeout: const Duration(seconds: 7),
    ),
  );

  final _box = LocalStorageService.getCategoriesBox();

  Future<List<CategoryModel>> fetchCategories() async {
    try {
      final res = await _dio.get("/categories");

      if (res.statusCode == 200 && res.data is List) {
        final List<CategoryModel> categories = (res.data as List)
            .map((json) => CategoryModel.fromJson(json))
            .toList();

        // Cache data locally
        await _box.clear();
        for (final c in categories) {
          await _box.put(c.id, c);
        }

        return categories;
      }

      return _loadFromCacheWithDefaults();
    } catch (e) {
      return _loadFromCacheWithDefaults();
    }
  }

  List<CategoryModel> _loadFromCacheWithDefaults() {
    final cached = _box.values.toList().cast<CategoryModel>();
    if (cached.isNotEmpty) return cached;

    final defaultCategories = [
      CategoryModel(id: "1", name: "Programming"),
      CategoryModel(id: "2", name: "Design"),
      CategoryModel(id: "3", name: "Marketing"),
      CategoryModel(id: "4", name: "Business"),
      CategoryModel(id: "5", name: "Personal Development"),
    ];

    for (final c in defaultCategories) {
      _box.put(c.id, c);
    }

    return defaultCategories;
  }

  List<CategoryModel> getCached() => _loadFromCacheWithDefaults();
}
