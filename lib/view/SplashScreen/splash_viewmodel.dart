import 'package:flutter/cupertino.dart';
import 'package:rasta_ai/helpers/navigate_helper.dart';
import 'package:rasta_ai/view/Home/HomePage.dart';

class SplashViewModel extends ChangeNotifier {
  late BuildContext context;

  init({required BuildContext context}) async {
    this.context = context;
    await Future.delayed(Duration(seconds: 2));
    NavigatorHelper().replace(Homepage());

    notifyListeners();
  }

  /* Future<void> checkLocalData(){
  
}
 */

  /* Future<void> checkLocalData() async {

    AppGlobal.printLog("AppGlobal.isAppLogin =>${AppGlobal.isAppLogin}");
    await Future.delayed(Duration(seconds: 2));

    if (AppGlobal.isAppLogin) {
      try {
        final currentUser = FirebaseAuth.instance.currentUser;
        if (currentUser != null) {
          final isDeviceInDatabase = await _deviceService
              .isCurrentDeviceInDatabase();
          if (!isDeviceInDatabase) {
            await _performSignOut();
            navigationToWelcome();
          } else {
            await _ensureDeviceRegistration();
            await _saveUserFcmToken();
            AppGlobal.isAccountOwner = true;
            navigationToHome();
          }
        } else {
          AppGlobal.printLog('No authenticated user found');
          await _performSignOut();
          navigationToWelcome();
        }
      } catch (e) {
        AppGlobal.printLog('Error during device validation: $e');
        await _performSignOut();
        navigationToWelcome();
      }
    } else {
      navigationToWelcome();
    }
    notifyListeners();
  }

  Future<void> _saveUserFcmToken() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final token = await FirebaseMessaging.instance.getToken();
      if (token == null) return;

      await FirebaseFirestore.instance.collection('users').doc(user.uid).update(
        {'fcmToken': token, 'lastTokenUpdatedAt': DateTime.now()},
      );

      AppGlobal.printLog(
        '✅ FCM token saved for user: ${user.uid} , \n token =====> $token',
      );

      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .update({
              'fcmToken': newToken,
              'lastTokenUpdatedAt': DateTime.now(),
            });
        AppGlobal.printLog('🔁 Token refreshed for user: ${user.uid}');
      });
    } catch (e) {
      AppGlobal.printLog('❌ Error saving FCM token: $e');
    }
  }

  Future<void> _ensureDeviceRegistration() async {
    try {
      // Register/update current device
      final response = await _deviceService.registerCurrentDevice();
      if (response.isSuccess) {
        AppGlobal.printLog('Device registration/update successful');
      } else {
        AppGlobal.printLog(
          'Device registration/update failed: ${response.message}',
        );
      }
    } catch (e) {
      AppGlobal.printLog('Error ensuring device registration: $e');
    }
  }

  Future<void> _performSignOut() async {
    try {
      // Sign out from both Google and Apple services
      await _googleSignInService.signOut();
      await _appleSignInService.signOut();

      // Clear all local data
      await HiveHelper().clear();

      // Update app state
      AppGlobal.isAppLogin = false;

      AppGlobal.printLog('Sign out completed successfully');
    } catch (e) {
      AppGlobal.printLog('Error during sign out: $e');
    }
  }

  void navigationToWelcome() {
    if (context.mounted) {
      NavigatorHelper().goToWelcome();
      // context.go('/welcome');
    }
  }

  void navigationToHome() {
    if (context.mounted) {
      NavigatorHelper().goToHome();
      // NavigatorHelper().goToQuestion(displayName: 'fdfsdf');

      // context.go('/home');
    }
  } */
}

/* import 'package:flutter/cupertino.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nymradigitalapp/Helper/HiveHelper.dart';
import 'package:nymradigitalapp/Helper/NavigatorHelper.dart';
import 'package:nymradigitalapp/Services/DeviceService.dart';
import 'package:nymradigitalapp/Services/GoogleSignInService.dart';
import 'package:nymradigitalapp/Services/AppleSignInService.dart';
import 'package:nymradigitalapp/Utils/AppGlobal.dart';
import 'package:nymradigitalapp/Utils/AppLocalKeys.dart';
import 'package:nymradigitalapp/View/BottomNavigation/BottomNavigationScreen.dart';
import 'package:nymradigitalapp/View/Onboarding/Welcome/WelcomeScreen.dart';

/*class SplashViewModel extends ChangeNotifier {
  late BuildContext context;
  final DeviceService _deviceService = DeviceService();
  final GoogleSignInService _googleSignInService = GoogleSignInService();
  final AppleSignInService _appleSignInService = AppleSignInService();

  String? get newEmail =>
      FirebaseAuth.instance.currentUser?.email?.trim().toLowerCase();

  init({required BuildContext context}) async {
    this.context = context;

    await checkLocalData();

    notifyListeners();
  }

  Future<void> checkLocalData() async {
    AppGlobal.isAppLogin = HiveHelper().getBool(AppLocalKeys.isLoginKey);

    AppGlobal.printLog("AppGlobal.isAppLogin =>${AppGlobal.isAppLogin}");
    await Future.delayed(Duration(seconds: 2));

    if (AppGlobal.isAppLogin) {
      try {
        final currentUser = FirebaseAuth.instance.currentUser;
        if (currentUser != null) {
          final isDeviceInDatabase = await _deviceService.isCurrentDeviceInDatabase();
          if (!isDeviceInDatabase) {
            await _performSignOut();
            navigationToWelcome();

          } else {
            await _ensureDeviceRegistration();
            AppGlobal.isAccountOwner = true;
            NavigatorHelper().removeUntil(BottomNavigationScreen());
          }
        }
        else {
          AppGlobal.printLog('No authenticated user found');
          await _performSignOut();
          navigationToWelcome();
        }
      } catch (e) {
        AppGlobal.printLog('Error during device validation: $e');
        await _performSignOut();
        navigationToWelcome();
      }
    } else {
      navigationToWelcome();
    }
    notifyListeners();
  }

  Future<void> _ensureDeviceRegistration() async {
    try {
      // Register/update current device
      final response = await _deviceService.registerCurrentDevice();
      if (response.isSuccess) {
        AppGlobal.printLog('Device registration/update successful');
      } else {
        AppGlobal.printLog(
          'Device registration/update failed: ${response.message}',
        );
      }
    } catch (e) {
      AppGlobal.printLog('Error ensuring device registration: $e');
    }
  }

  Future<void> _performSignOut() async {
    try {
      // Sign out from both Google and Apple services
      await _googleSignInService.signOut();
      await _appleSignInService.signOut();

      // Clear all local data
      await HiveHelper().clear();

      // Update app state
      AppGlobal.isAppLogin = false;

      AppGlobal.printLog('Sign out completed successfully');
    } catch (e) {
      AppGlobal.printLog('Error during sign out: $e');
    }
  }

  void navigationToWelcome() {
    NavigatorHelper().removeUntil(WelcomeScreen());
  }
}*/

class SplashViewModel extends ChangeNotifier {
  late BuildContext context;
  final DeviceService _deviceService = DeviceService();
  final GoogleSignInService _googleSignInService = GoogleSignInService();
  final AppleSignInService _appleSignInService = AppleSignInService();

  String? get newEmail => FirebaseAuth.instance.currentUser?.email?.trim().toLowerCase();

  init({required BuildContext context}) async {
    this.context = context;

    await checkLocalData();

    notifyListeners();
  }

  Future<void> checkLocalData() async {
    AppGlobal.isAppLogin = HiveHelper().getBool(AppLocalKeys.isLoginKey);

    AppGlobal.printLog("AppGlobal.isAppLogin =>${AppGlobal.isAppLogin}");
    await Future.delayed(Duration(seconds: 2));

    if (AppGlobal.isAppLogin) {
      try {
        final currentUser = FirebaseAuth.instance.currentUser;
        if (currentUser != null) {
          final isDeviceInDatabase = await _deviceService.isCurrentDeviceInDatabase();
          if (!isDeviceInDatabase) {
            await _performSignOut();
            navigationToWelcome();
          } else {
            await _ensureDeviceRegistration();
            
            await _saveUserFcmToken();

            AppGlobal.isAccountOwner = true;
            NavigatorHelper().removeUntil(BottomNavigationScreen());
          }
        } else {
          AppGlobal.printLog('No authenticated user found');
          await _performSignOut();
          navigationToWelcome();
        }
      } catch (e) {
        AppGlobal.printLog('Error during device validation: $e');
        await _performSignOut();
        navigationToWelcome();
      }
    } else {
      navigationToWelcome();
    }
    notifyListeners();
  }

  Future<void> _saveUserFcmToken() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final token = await FirebaseMessaging.instance.getToken();
      if (token == null) return;

      await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
        'fcmToken': token,
        'lastTokenUpdatedAt': DateTime.now(),
      });

      AppGlobal.printLog('✅ FCM token saved for user: ${user.uid}');

      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
          'fcmToken': newToken,
          'lastTokenUpdatedAt': DateTime.now(),
        });
        AppGlobal.printLog('🔁 Token refreshed for user: ${user.uid}');
      });
    } catch (e) {
      AppGlobal.printLog('❌ Error saving FCM token: $e');
    }
  }

  Future<void> _ensureDeviceRegistration() async {
    try {
      final response = await _deviceService.registerCurrentDevice();
      if (response.isSuccess) {
        AppGlobal.printLog('Device registration/update successful');
      } else {
        AppGlobal.printLog('Device registration/update failed: ${response.message}');
      }
    } catch (e) {
      AppGlobal.printLog('Error ensuring device registration: $e');
    }
  }

  Future<void> _performSignOut() async {
    try {
      await _googleSignInService.signOut();
      await _appleSignInService.signOut();
      await HiveHelper().clear();
      AppGlobal.isAppLogin = false;
      AppGlobal.printLog('Sign out completed successfully');
    } catch (e) {
      AppGlobal.printLog('Error during sign out: $e');
    }
  }

  void navigationToWelcome() {
    NavigatorHelper().removeUntil(WelcomeScreen());
  }
}
 */
