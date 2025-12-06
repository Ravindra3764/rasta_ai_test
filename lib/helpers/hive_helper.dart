import 'package:hive_flutter/hive_flutter.dart';
import 'package:rasta_ai/models/category_model.dart';
import 'package:rasta_ai/models/course_model.dart';
import 'package:rasta_ai/utils/app_global.dart';

class HiveCourseHelper {
  static const String _coursesBoxName = 'courses_box';
  static const String _categoriesBoxName = 'categories_box';
  static Box? _coursesBox;
  static Box? _categoriesBox;

  // Initialize Hive (call this in main.dart before runApp)
  static Future<void> init() async {
    await Hive.initFlutter();
    _coursesBox = await Hive.openBox(_coursesBoxName);
    _categoriesBox = await Hive.openBox(_categoriesBoxName);
  }

  // Get the box instance
  static Box get box {
    if (_coursesBox == null || !_coursesBox!.isOpen) {
      throw Exception(
        'Hive box is not initialized. Call HiveCourseHelper.init() first.',
      );
    }

    return _coursesBox!;
  }

  static Box get categoryBox {
    if (_categoriesBox == null || !_categoriesBox!.isOpen) {
      throw Exception(
        'Categories box is not initialized. Call HiveCourseHelper.init() first.',
      );
    }
    return _categoriesBox!;
  }

  // ============================================
  // CREATE - Add a new course
  // ============================================
  static Future<void> addCourse(CourseModel course) async {
    try {
      await box.put(course.id, course.toMap());
      AppGlobal.printLog('✅ Course added: ${course.title}');
    } catch (e) {
      AppGlobal.printLog('❌ Error adding course: $e');
      rethrow;
    }
  }

  static Future<void> saveCategoryList(List<CategoryModel> category) async {
    try {
      if (category.isEmpty) {
        AppGlobal.printLog(
          '⚠️ Received empty category list — keeping existing categories',
        );
        return;
      }
      await categoryBox.clear();
      final Map<String, Map<String, dynamic>> entries = {
        for (var c in category) c.id: c.toJson(),
      };
      if (entries.isNotEmpty) {
        await categoryBox.putAll(entries);
      }
      AppGlobal.printLog('✅ All category saved');
    } catch (e) {
      AppGlobal.printLog('❌ Error saving course list: $e');
      rethrow;
    }
  }

  static List<CategoryModel> getAllCategory() {
    return categoryBox.values
        .map((e) => CategoryModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  // ============================================
  // READ - Get all courses
  // ============================================
  static List<CourseModel> getAllCourses() {
    try {
      final List<CourseModel> courses = [];
      for (var key in box.keys) {
        final data = box.get(key);
        if (data is Map) {
          courses.add(CourseModel.fromMap(Map<String, dynamic>.from(data)));
        }

        courses.sort((a, b) {
          try {
            final aTime = int.parse(a.id);
            final bTime = int.parse(b.id);
            return bTime.compareTo(aTime); // Descending order (newest first)
          } catch (e) {
            return 0; // If parsing fails, keep original order
          }
        });
      }
      return courses;
    } catch (e) {
      AppGlobal.printLog('❌ Error getting all courses: $e');
      return [];
    }
  }

  // ============================================
  // READ - Get a single course by ID
  // ============================================
  static CourseModel? getCourseById(String id) {
    try {
      final data = box.get(id);
      if (data != null && data is Map) {
        return CourseModel.fromMap(Map<String, dynamic>.from(data));
      }
      return null;
    } catch (e) {
      print('❌ Error getting course by id: $e');
      return null;
    }
  }

  // ============================================
  // READ - Get courses by category
  // ============================================
  static List<CourseModel> getCoursesByCategory(String category) {
    try {
      final allCourses = getAllCourses();
      return allCourses
          .where(
            (course) => course.category.toLowerCase() == category.toLowerCase(),
          )
          .toList();
    } catch (e) {
      AppGlobal.printLog('❌ Error getting courses by category: $e');
      return [];
    }
  }

  // ============================================
  // READ - Search courses by title
  // ============================================
  static List<CourseModel> searchCourses(String query) {
    try {
      final allCourses = getAllCourses();
      return allCourses
          .where(
            (course) =>
                course.title.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    } catch (e) {
      AppGlobal.printLog('❌ Error searching courses: $e');
      return [];
    }
  }

  // ============================================
  // UPDATE - Update an existing course
  // ============================================
  static Future<void> updateCourse(CourseModel course) async {
    try {
      if (box.containsKey(course.id)) {
        await box.put(course.id, course.toMap());
        AppGlobal.printLog('✅ Course updated: ${course.title}');
      } else {
        // AppGlobal.pri('⚠️ Course with id ${course.id} not found');
      }
    } catch (e) {
      AppGlobal.printLog('❌ Error updating course: $e');
      rethrow;
    }
  }

  // ============================================
  // DELETE - Delete a course by ID
  // ============================================
  static Future<void> deleteCourse(String id) async {
    try {
      await box.delete(id);
      AppGlobal.printLog('✅ Course deleted with id: $id');
    } catch (e) {
      AppGlobal.printLog('❌ Error deleting course: $e');
      rethrow;
    }
  }

  // ============================================
  // DELETE - Delete multiple courses
  // ============================================
  static Future<void> deleteCourses(List<String> ids) async {
    try {
      await box.deleteAll(ids);
      AppGlobal.printLog('✅ ${ids.length} courses deleted');
    } catch (e) {
      AppGlobal.printLog('❌ Error deleting multiple courses: $e');
      rethrow;
    }
  }

  // ============================================
  // DELETE - Clear all courses
  // ============================================
  static Future<void> clearAllCourses() async {
    try {
      await box.clear();
      AppGlobal.printLog('✅ All courses cleared');
    } catch (e) {
      AppGlobal.printLog('❌ Error clearing all courses: $e');
      rethrow;
    }
  }

  // ============================================
  // UTILITY - Get total number of courses
  // ============================================
  static int getTotalCourses() {
    return box.length;
  }

  // ============================================
  // UTILITY - Check if course exists
  // ============================================
  static bool courseExists(String id) {
    return box.containsKey(id);
  }

  // ============================================
  // UTILITY - Get total lessons across all courses
  // ============================================
  static int getTotalLessons() {
    final courses = getAllCourses();
    return courses.fold(0, (sum, course) => sum + course.lessons);
  }

  // ============================================
  // UTILITY - Get total score across all courses
  // ============================================
  static int getTotalScore() {
    final courses = getAllCourses();
    return courses.fold(0, (sum, course) => sum + course.score);
  }

  // ============================================
  // UTILITY - Listen to box changes (for real-time updates)
  // ============================================
  static Stream<BoxEvent> watchCourses() {
    return box.watch();
  }

  // ============================================
  // UTILITY - Get courses sorted by score
  // ============================================
  static List<CourseModel> getCoursesSortedByScore({bool descending = true}) {
    final courses = getAllCourses();
    courses.sort(
      (a, b) =>
          descending ? b.score.compareTo(a.score) : a.score.compareTo(b.score),
    );
    return courses;
  }

  // ============================================
  // UTILITY - Get courses sorted by lessons
  // ============================================
  static List<CourseModel> getCoursesSortedByLessons({bool descending = true}) {
    final courses = getAllCourses();
    courses.sort(
      (a, b) => descending
          ? b.lessons.compareTo(a.lessons)
          : a.lessons.compareTo(b.lessons),
    );
    return courses;
  }

  // ============================================
  // Close the box (call when app is closed)
  // ============================================
  static Future<void> close() async {
    await box.close();
  }
}
