import 'package:flutter/material.dart';
import 'package:rasta_ai/helpers/hive_helper.dart';
import 'package:rasta_ai/models/category_model.dart';
import 'package:rasta_ai/models/course_model.dart';

class HomePageViewmodel extends ChangeNotifier {
  late BuildContext context;
  List<CourseModel> allCourses = [];
  List<CourseModel> originalCourses = [];
  List<CategoryModel> categories = [];
  String selectedCategory = 'All';

  final TextEditingController searchController = TextEditingController();
  String _searchQuery = '';

  init({required BuildContext context}) {
    this.context = context;
    loadCourses();
    loadAllData();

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
    originalCourses = HiveCourseHelper.getAllCourses();
    allCourses = List.from(originalCourses);

    notifyListeners();
  }

  void loadAllData() {
    categories =
        [CategoryModel(id: 'all', name: 'All')] +
        HiveCourseHelper.getAllCategory();
    originalCourses = HiveCourseHelper.getAllCourses();
    allCourses = List.from(originalCourses);
    applyFilters();
    notifyListeners();
  }

  void applyFilters() {
    final q = _searchQuery.trim().toLowerCase();
    List<CourseModel> filtered = List.from(originalCourses);

    if (selectedCategory.isNotEmpty && selectedCategory != 'All') {
      filtered = filtered
          .where(
            (c) =>
                (c.category ?? '').toLowerCase() ==
                selectedCategory.toLowerCase(),
          )
          .toList();
    }

    if (q.isNotEmpty) {
      filtered = filtered
          .where((c) => (c.title ?? '').toLowerCase().contains(q))
          .toList();
    }

    allCourses = filtered;
    notifyListeners();
  }

  void onSearchChanged(String query) {
    final q = query.trim();
    if (q.isEmpty) {
      loadCourses();
      _searchQuery = '';
      applyFilters();
      return;
    }
    allCourses = HiveCourseHelper.searchCourses(q);
    notifyListeners();
  }

  void selectCategory(String categoryName) {
    selectedCategory = categoryName;
    applyFilters();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
