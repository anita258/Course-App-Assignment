import 'package:uuid/uuid.dart';
import '../models/course_model.dart';
import '../services/local_storage_service.dart';

class CourseRepository {
  final _box = LocalStorageService.getCoursesBox();
  final _uuid = const Uuid();

  List<CourseModel> getAll() {
    return _box.values.toList();
  }

  Future<void> add(CourseModel course) async {
    await _box.put(course.id, course);
  }

  Future<void> update(CourseModel course) async {
    await _box.put(course.id, course);
  }

  Future<void> delete(String id) async {
    await _box.delete(id);
  }

  String createId() => _uuid.v4();
}
