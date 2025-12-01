import 'package:hive/hive.dart';
import '../models/course_model.dart';
import '../models/category_model.dart';

class LocalStorageService {
  static const String coursesBox = 'courses_box';
  static const String categoriesBox = 'categories_box';

  static Future<void> init() async {
    await Hive.openBox<CourseModel>(coursesBox);
    await Hive.openBox<CategoryModel>(categoriesBox);
  }

  static Box<CourseModel> getCoursesBox() => Hive.box<CourseModel>(coursesBox);

  static Box<CategoryModel> getCategoriesBox() =>
      Hive.box<CategoryModel>(categoriesBox);
}
