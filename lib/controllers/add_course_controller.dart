import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../models/course_model.dart';
import '../models/category_model.dart';
import '../repositories/course_repository.dart';
import '../repositories/category_repository.dart';

class AddCourseController extends GetxController {
  final CourseRepository courseRepo = Get.find();
  final CategoryRepository categoryRepo = Get.find();

  RxBool isCategoryLoading = true.obs;
  RxList<CategoryModel> categories = <CategoryModel>[].obs;

  var title = "".obs;
  var description = "".obs;
  var selectedCategoryId = "".obs;
  var lessons = 0.obs;

  CourseModel? editingCourse;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      isCategoryLoading(true);
      final fetched = await categoryRepo.fetchCategories();
      categories.value = fetched;

      if (categories.isNotEmpty && selectedCategoryId.isEmpty) {
        selectedCategoryId.value = categories.first.id;
      }
    } catch (e) {
      final cached = categoryRepo.getCached();
      categories.value = cached;

      if (categories.isNotEmpty && selectedCategoryId.isEmpty) {
        selectedCategoryId.value = categories.first.id;
      }
    } finally {
      isCategoryLoading(false);
    }
  }

  void loadCourseForEditing(CourseModel course) {
    editingCourse = course;
    title.value = course.title;
    description.value = course.description;
    selectedCategoryId.value = course.categoryId;
    lessons.value = course.lessons;
  }

  Future<void> saveCourse() async {
    if (title.isEmpty ||
        description.isEmpty ||
        selectedCategoryId.isEmpty ||
        lessons.value <= 0) {
      Get.snackbar("Error", "Please fill all fields properly");
      return;
    }

    int score = title.value.length * lessons.value;

    if (editingCourse != null) {
      editingCourse!
        ..title = title.value
        ..description = description.value
        ..categoryId = selectedCategoryId.value
        ..lessons = lessons.value
        ..score = score;

      await courseRepo.update(editingCourse!);
    } else {
      String id = const Uuid().v4();
      CourseModel course = CourseModel(
        id: id,
        title: title.value,
        description: description.value,
        categoryId: selectedCategoryId.value,
        lessons: lessons.value,
        score: score,
      );
      await courseRepo.add(course);
    }

    Get.back();
  }
}
