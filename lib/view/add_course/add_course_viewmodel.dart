import 'package:flutter/material.dart';

class AddCourseViewmodel extends ChangeNotifier {
  late BuildContext context;

  late TextEditingController title, description, category, numberOfLesson;

  init({required BuildContext context}) {
    this.context = context;
    title = TextEditingController();
    description = TextEditingController();
    category = TextEditingController();
    numberOfLesson = TextEditingController();
    notifyListeners();
  }

  int get scorePreview {
    final titleLength = title.text.length;
    final lessons = int.tryParse(numberOfLesson.text) ?? 0;
    return titleLength * lessons;
  }
}
