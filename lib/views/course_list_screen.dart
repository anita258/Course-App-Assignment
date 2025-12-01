import 'package:course_app/theme/colors.dart';
import 'package:course_app/widgets/category_filter.dart';
import 'package:course_app/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../controllers/course_list_controller.dart';
import '../controllers/add_course_controller.dart';
import 'add_course_screen.dart';
import 'edit_course_screen.dart';
import 'course_detail_screen.dart';
import '../models/course_model.dart';
import '../models/category_model.dart';

class CourseListScreen extends StatelessWidget {
  final CourseListController controller = Get.put(CourseListController());
  final AddCourseController categoryController = Get.put(AddCourseController());

  CourseListScreen({super.key});

  String getCategoryName(String id) {
    final category = categoryController.categories.firstWhereOrNull(
      (c) => c.id == id,
    );
    return category?.name ?? "Unknown";
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text("My Courses"), elevation: 4),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.add, color: Colors.white),
          onPressed: () async {
            await Get.to(() => AddCourseScreen());
            controller.loadCourses();
          },
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 12.0,
                  right: 12.0,
                  left: 12.0,
                  bottom: 0,
                ),
                child: SearchField(
                  hint: "Search courses...",

                  onChanged: (v) => controller.searchText.value = v,
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: Obx(() {
                  final categories = [
                    CategoryModel(id: "All", name: "All Categories"),
                    ...categoryController.categories,
                  ];

                  return CategoryFilter(
                    categories: categories,
                    selectedCategoryId: controller.selectedCategoryId.value,
                    onChanged: (v) => controller.selectedCategoryId.value = v,
                  );
                }),
              ),

              const SizedBox(height: 12),

              Expanded(
                child: Obx(() {
                  if (controller.filteredCourses.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 180,
                            width: 180,
                            child: Lottie.asset(
                              'assets/images/noCourse.json',
                              fit: BoxFit.contain,
                            ),
                          ),
                          const Text(
                            "No courses found",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: controller.filteredCourses.length,
                    itemBuilder: (_, index) {
                      final CourseModel course =
                          controller.filteredCourses[index];
                      return InkWell(
                        onTap: () {
                          Get.to(() => CourseDetailScreen(course: course));
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        course.title,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.purple.shade100,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Obx(() {
                                        if (categoryController
                                                .isCategoryLoading
                                                .value ||
                                            categoryController
                                                .categories
                                                .isEmpty) {
                                          return const Text(
                                            "Loading...",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: AppColors.textPrimary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          );
                                        }

                                        return Text(
                                          getCategoryName(course.categoryId),
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AppColors.textPrimary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        );
                                      }),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  course.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[700],
                                    height: 1.4,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Text(
                                            "Lessons: ${course.lessons},",
                                            style: const TextStyle(
                                              fontSize: 13,
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 12,
                                          ), 
                                          Text(
                                            "Score: ${course.score}",
                                            style: const TextStyle(
                                              fontSize: 13,
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Row(
                                      children: [
                                        IconButton(
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          icon: const Icon(
                                            Icons.edit,
                                            color: Colors.blue,
                                            size: 20,
                                          ),
                                          onPressed: () async {
                                            await Get.to(
                                              () => EditCourseScreen(
                                                course: course,
                                              ),
                                            );
                                            controller.loadCourses();
                                          },
                                        ),
                                        IconButton(
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          icon: const Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                            size: 20,
                                          ),
                                          onPressed: () => controller
                                              .deleteCourse(course.id),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          );
        }),
      ),
    );
  }
}
