import 'package:flutter/material.dart';
import 'package:rasta_ai/models/course_model.dart';

class AddCourseViewmodel extends ChangeNotifier {
  late BuildContext context;
  late CourseModel? course;
  String selectedCategoryAdd = 'Development';
  late TextEditingController title, description, category, numberOfLesson;

  init({required BuildContext context, CourseModel? course}) {
    this.context = context;
    this.course = course;
    title = TextEditingController();
    description = TextEditingController();
    category = TextEditingController();
    numberOfLesson = TextEditingController();
    if (course != null) {
      populateCourse(course);
    }
    notifyListeners();
  }

  void populateCourse(CourseModel course) {
    title.text = course.title;
    description.text = course.description;
    category.text = course.category;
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
