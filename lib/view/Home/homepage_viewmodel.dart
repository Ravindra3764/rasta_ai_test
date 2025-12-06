import 'package:flutter/material.dart';
import 'package:rasta_ai/helpers/hive_helper.dart';
import 'package:rasta_ai/models/course_model.dart';

class HomePageViewmodel extends ChangeNotifier {
  late BuildContext context;
  List<CourseModel> mockCourses = [];

  init({required BuildContext context}) {
    this.context = context;
    loadCourses();
    // HiveCourseHelper.clearAllCourses();
    notifyListeners();
  }

  void loadCourses() {
    mockCourses = HiveCourseHelper.getAllCourses();
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
