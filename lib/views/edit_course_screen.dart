import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/add_course_controller.dart';
import '../models/course_model.dart';
import '../widgets/category_filter.dart';

class EditCourseScreen extends StatelessWidget {
  final CourseModel course;
  final AddCourseController controller = Get.put(AddCourseController());

  EditCourseScreen({super.key, required this.course}) {
    controller.loadCourseForEditing(course); 
  }

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController(text: controller.title.value);
    final descController = TextEditingController(
      text: controller.description.value,
    );
    final lessonsController = TextEditingController(
      text: controller.lessons.value.toString(),
    );

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Course"), elevation: 4),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(hintText: "Course Title"),
                onChanged: (v) => controller.title.value = v,
              ),
              const SizedBox(height: 16),

             
              TextField(
                controller: descController,
                decoration: const InputDecoration(
                  hintText: "Course Description",
                ),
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
                controller: lessonsController,
                decoration: const InputDecoration(
                  hintText: "Number of Lessons",
                  suffixIcon: Icon(Icons.format_list_numbered),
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
                    "Update Course",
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
