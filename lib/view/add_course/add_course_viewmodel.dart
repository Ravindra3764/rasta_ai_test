import 'package:flutter/material.dart';
import 'package:rasta_ai/helpers/hive_helper.dart';
import 'package:rasta_ai/models/category_model.dart';
import 'package:rasta_ai/models/course_model.dart';
import 'package:rasta_ai/services/api_service.dart';
import 'package:rasta_ai/utils/app_global.dart';

class AddCourseViewmodel extends ChangeNotifier {
  // late BuildContext context;
  late CourseModel? course;
  final ApiService apiService = ApiService();
  bool isEdit = false;
  String selectedCategoryAdd = "";
  late TextEditingController title, description, category, numberOfLesson;
  bool isLoading = false;

  List<CategoryModel> categories = [];

  init({CourseModel? course, required bool isEdit}) {
    // this.context = context;
    this.isEdit = isEdit;
    this.course = course;
    title = TextEditingController();
    description = TextEditingController();
    category = TextEditingController();
    numberOfLesson = TextEditingController();
    Future(() {
      loadCatogory();
    });
    categories = HiveCourseHelper.getAllCategory();

    selectedCategoryAdd = categories.isNotEmpty ? categories.first.name : "All";
    if (course != null) {
      populateCourse(course);
    }
    notifyListeners();
  }

  Future<void> loadCatogory() async {
    if (!AppGlobal.isInternetAvailable.value) {
      AppGlobal.printLog("No Internet Connection");
      return;
    }
    isLoading = true;
    notifyListeners();

    try {
      final response = await apiService.fetchCategories();

      if (response.isSuccess && response.data != null) {
        await HiveCourseHelper.saveCategoryList(response.data);
        categories = HiveCourseHelper.getAllCategory();
        AppGlobal.printLog(categories.first.name);
        isLoading = false;
        notifyListeners();
      } else {
        isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      isLoading = false;
      AppGlobal.printLog(e.toString());
    }
  }

  void addCourses() async {
    try {
      if (isEdit && course != null) {
        final update = course?.copyWith(
          title: title.text.trim(),
          description: description.text.trim(),
          category: selectedCategoryAdd,
          lessons: int.tryParse(numberOfLesson.text) ?? 0,
        );

        await HiveCourseHelper.updateCourse(update!);
      } else {
        course = CourseModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title.text,
          description: description.text,
          category: selectedCategoryAdd,
          lessons: int.tryParse(numberOfLesson.text) ?? 0,
          score: scorePreview,
        );

        HiveCourseHelper.addCourse(course!);
        AppGlobal.printLog("Course Added Successfully");
      }
    } catch (e) {
      AppGlobal.printLog("Error adding course: $e");
    }
  }

  bool get areAllFieldsFilled {
    return [
      title.text,
      description.text,
      numberOfLesson.text,
      // category.text,
    ].every((value) => value.isNotEmpty);
  }

  void addCourse() {}

  void populateCourse(CourseModel course) {
    title.text = course.title;
    description.text = course.description;
    category.text = course.category;
    selectedCategoryAdd = course.category;
    numberOfLesson.text = course.lessons.toString();
    notifyListeners();
  }

  int get scorePreview {
    final titleLength = title.text.length;
    final lessons = int.tryParse(numberOfLesson.text) ?? 0;
    return titleLength * lessons;
  }

  void updateScore() {
    notifyListeners();
  }

  void setSelectedCategoryAdd(String category) {
    selectedCategoryAdd = category;
    notifyListeners();
  }
}
