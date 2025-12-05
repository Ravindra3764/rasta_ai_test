import 'package:flutter/material.dart';
import 'package:rasta_ai/models/course_model.dart';

class HomePageViewmodel extends ChangeNotifier {
  late BuildContext context;

  init({required BuildContext context}) {
    this.context = context;

    notifyListeners();
  }

  /* class CourseManagerViewModel extends ChangeNotifier { */
  String _activeScreen = 'list';
  String _selectedCategory = 'all';
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController lessonsController = TextEditingController();
  String _selectedCategoryAdd = 'Development';

  String get activeScreen => _activeScreen;
  String get selectedCategory => _selectedCategory;
  String get selectedCategoryAdd => _selectedCategoryAdd;

  final List<CourseModel> mockCourses = [
    CourseModel(
      id: "1",
      title: 'Advanced Flutter Development',
      description: 'Master Flutter with advanced concepts',
      category: 'Development',
      lessons: 24,
      score: 648,
    ),
    CourseModel(
      id: "2",
      title: 'UI/UX Design Fundamentals',
      description: 'Learn the basics of user interface design',
      category: 'Design',
      lessons: 16,
      score: 448,
    ),
    CourseModel(
      id: "3",
      title: 'Mobile Architecture',
      description: 'Clean architecture patterns for mobile apps',
      category: 'Business',
      lessons: 12,
      score: 228,
    ),
    CourseModel(
      id: "1",
      title: 'Advanced Flutter Development',
      description: 'Master Flutter with advanced concepts',
      category: 'Marketing',
      lessons: 24,
      score: 648,
    ),
  ];

  final List<String> categories = [
    'All',
    'Development',
    'Design',
    'Business',
    'Marketing',
  ];

  int get scorePreview {
    final titleLength = titleController.text.length;
    final lessons = int.tryParse(lessonsController.text) ?? 0;
    return titleLength * lessons;
  }

  void setActiveScreen(String screen) {
    _activeScreen = screen;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSelectedCategoryAdd(String category) {
    _selectedCategoryAdd = category;
    notifyListeners();
  }

  void updateScore() {
    notifyListeners();
  }

  Color getCategoryColor(String category) {
    switch (category) {
      case 'Development':
        return Colors.blue.shade100;
      case 'Design':
        return Colors.purple.shade100;
      case 'Business':
        return Colors.green.shade100;
      case 'Marketing':
        return Colors.orange.shade100;
      default:
        return Colors.grey.shade100;
    }
  }

  Color getCategoryTextColor(String category) {
    switch (category) {
      case 'Development':
        return Colors.blue.shade700;
      case 'Design':
        return Colors.purple.shade700;
      case 'Business':
        return Colors.green.shade700;
      case 'Marketing':
        return Colors.orange.shade700;
      default:
        return Colors.grey.shade700;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    lessonsController.dispose();
    super.dispose();
  }
}
