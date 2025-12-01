import 'package:hive/hive.dart';

part 'course_model.g.dart';

@HiveType(typeId: 0)
class CourseModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  String categoryId;

  @HiveField(4)
  int lessons;

  @HiveField(5)
  int score;

  CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.lessons,
    required this.score,
  });
}
