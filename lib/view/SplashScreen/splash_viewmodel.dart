import 'package:flutter/cupertino.dart';
import 'package:rasta_ai/helpers/hive_helper.dart';
import 'package:rasta_ai/helpers/navigate_helper.dart';
import 'package:rasta_ai/services/api_service.dart';
import 'package:rasta_ai/utils/app_global.dart';
import 'package:rasta_ai/view/Home/HomePage.dart';

class SplashViewModel extends ChangeNotifier {
  late BuildContext context;

  init({required BuildContext context}) async {
    this.context = context;
    await Future.delayed(Duration(seconds: 2));
    loadCatogory();
    NavigatorHelper().replace(Homepage());

    notifyListeners();
  }

  Future<void> loadCatogory() async {
    if (!AppGlobal.isInternetAvailable.value) {
      AppGlobal.printLog("No Internet Connection");
      return;
    }

    try {
      final response = await ApiService().fetchCategories();

      if (response.isSuccess && response.data != null) {
        await HiveCourseHelper.saveCategoryList(response.data!);
        // isLoading = false;
        notifyListeners();
      } else {
        // isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      // isLoading = false;
      AppGlobal.printLog(e.toString());
    }
  }
}
