import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/add_course_controller.dart';
import '../widgets/category_filter.dart';

class AddCourseScreen extends StatelessWidget {
  final AddCourseController controller = Get.put(AddCourseController());

  AddCourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Course"), elevation: 4),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: InputDecoration(hintText: "Course Title"),
                onChanged: (v) => controller.title.value = v,
              ),
              const SizedBox(height: 16),

              TextField(
                decoration: InputDecoration(hintText: "Course Description"),
                maxLines: 4,
                onChanged: (v) => controller.description.value = v,
              ),
              const SizedBox(height: 16),

              Obx(() {
                if (controller.isCategoryLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (controller.categories.isEmpty) {
                  return const Text("No categories available");
                }
                return CategoryFilter(
                  categories: controller.categories,
                  selectedCategoryId: controller.selectedCategoryId.value,
                  onChanged: (v) => controller.selectedCategoryId.value = v,
                );
              }),
              const SizedBox(height: 16),

              TextField(
                decoration: InputDecoration(
                  hintText: "Number of Lessons",
                  suffixIcon: const Icon(Icons.format_list_numbered),
                ),
                keyboardType: TextInputType.number,
                onChanged: (v) =>
                    controller.lessons.value = int.tryParse(v) ?? 0,
              ),
              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: controller.saveCourse,
                  child: const Text(
                    "Save Course",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
