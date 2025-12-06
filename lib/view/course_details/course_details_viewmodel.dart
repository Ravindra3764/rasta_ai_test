import 'package:flutter/material.dart';

class CourseDetailsViewmodel extends ChangeNotifier {
  late BuildContext context;

  init({required BuildContext context}) {
    this.context = context;
    notifyListeners();
  }
}
