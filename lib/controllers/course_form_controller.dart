import 'package:get/get.dart';
import '../models/course_model.dart';
import '../models/category_model.dart';
import '../repositories/course_repository.dart';
import '../repositories/category_repository.dart';

class CourseFormController extends GetxController {
  final CourseRepository courseRepo;
  final CategoryRepository categoryRepo;

  CourseFormController({required this.courseRepo, required this.categoryRepo});
  RxString title = "".obs;
  RxString description = "".obs;
  RxString selectedCategory = "".obs;
  RxInt lessons = 0.obs;

  RxList<CategoryModel> categories = <CategoryModel>[].obs;

  RxBool isLoading = false.obs;

  CourseModel? editingCourse;

  @override
  void onInit() {
    loadCategories();
    super.onInit();
  }

  Future<void> loadCategories() async {
    categories.value = await categoryRepo.fetchCategories();

    if (categories.isNotEmpty) {
      selectedCategory.value = categories.first.id;
    }
  }

  int calculateScore() {
    return title.value.length * lessons.value;
  }

  Future<void> addCourse() async {
    final course = CourseModel(
      id: courseRepo.createId(),
      title: title.value,
      description: description.value,
      categoryId: selectedCategory.value,
      lessons: lessons.value,
      score: calculateScore(),
    );

    await courseRepo.add(course);
  }

  Future<void> updateCourse() async {
    if (editingCourse == null) return;

    editingCourse!
      ..title = title.value
      ..description = description.value
      ..categoryId = selectedCategory.value
      ..lessons = lessons.value
      ..score = calculateScore();

    await courseRepo.update(editingCourse!);
  }

  void loadCourseForEditing(CourseModel course) {
    editingCourse = course;

    title.value = course.title;
    description.value = course.description;
    selectedCategory.value = course.categoryId;
    lessons.value = course.lessons;
  }
}
