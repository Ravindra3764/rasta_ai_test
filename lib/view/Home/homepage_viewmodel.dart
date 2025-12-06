import 'package:flutter/material.dart';
import 'package:rasta_ai/helpers/hive_helper.dart';
import 'package:rasta_ai/models/course_model.dart';

class HomePageViewmodel extends ChangeNotifier {
  late BuildContext context;
  List<CourseModel> mockCourses = [];

  final TextEditingController searchController = TextEditingController();
  String _searchQuery = '';

  init({required BuildContext context}) {
    this.context = context;
    loadCourses();

    searchController.addListener(() {
      final q = searchController.text;
      if (q == _searchQuery) return;
      _searchQuery = q;
      onSearchChanged(q);
    });
    // HiveCourseHelper.clearAllCourses();
    notifyListeners();
  }

  void loadCourses() {
    mockCourses = HiveCourseHelper.getAllCourses();
    notifyListeners();
  }

  void onSearchChanged(String query) {
    final q = query.trim();
    if (q.isEmpty) {
      loadCourses();
      return;
    }
    mockCourses = HiveCourseHelper.searchCourses(q);
    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
