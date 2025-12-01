import 'package:get/get.dart';
import '../models/course_model.dart';
import '../repositories/course_repository.dart';

class CourseListController extends GetxController {
  final CourseRepository courseRepo = Get.find();

  RxList<CourseModel> courses = <CourseModel>[].obs;
  RxList<CourseModel> filteredCourses = <CourseModel>[].obs;

  RxBool isLoading = false.obs;
  RxString searchText = "".obs;
  RxString selectedCategoryId = "All".obs;

  @override
  void onInit() {
    super.onInit();
    loadCourses();

    everAll([searchText, selectedCategoryId], (_) => applyFilter());
  }

  Future<void> loadCourses() async {
    isLoading(true);
    final storedCourses = await courseRepo.getAll();
    courses.value = storedCourses;
    applyFilter();
    isLoading(false);
  }

  void applyFilter() {
    List<CourseModel> temp = List.from(courses);

    if (searchText.isNotEmpty) {
      temp = temp
          .where(
            (c) =>
                c.title.toLowerCase().contains(searchText.value.toLowerCase()),
          )
          .toList();
    }

    if (selectedCategoryId.value != "All") {
      temp = temp
          .where((c) => c.categoryId == selectedCategoryId.value)
          .toList();
    }

    filteredCourses.value = temp;
  }

  Future<void> deleteCourse(String courseId) async {
    final confirmed = await Get.defaultDialog(
      title: "Delete Course",
      middleText: "Are you sure you want to delete this course?",
      textConfirm: "Yes",
      textCancel: "No",
      onConfirm: () {
        Get.back(result: true);
      },
      onCancel: () {
        Get.back(result: false);
      },
    );

    if (confirmed == true) {
      await courseRepo.delete(courseId);
      await loadCourses();
      Get.snackbar("Deleted", "Course deleted successfully");
    }
  }
}
