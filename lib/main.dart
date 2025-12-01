import 'package:course_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/course_model.dart';
import 'models/category_model.dart';
import 'repositories/course_repository.dart';
import 'repositories/category_repository.dart';
import 'services/local_storage_service.dart';
import 'views/course_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(CourseModelAdapter());
  Hive.registerAdapter(CategoryModelAdapter());

  await LocalStorageService.init();

  Get.put(CourseRepository());
  Get.put(CategoryRepository());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Course Manager",
      theme: AppTheme.lightTheme,

      home: CourseListScreen(),
    );
  }
}
