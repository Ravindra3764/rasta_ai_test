import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppGlobal {
  // TODO Global Level Declare
  static ValueNotifier<bool> isInternetAvailable = ValueNotifier<bool>(true);

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  // ✅ Updated navigator key to work with go_router
  // static GlobalKey<NavigatorState> get navigatorKey =>
  //     AppRouter.router.routerDelegate.navigatorKey;

  // ✅ Legacy navigator key for backward compatibility
  static final GlobalKey<NavigatorState> _legacyNavigatorKey =
      GlobalKey<NavigatorState>();
  static GlobalKey<NavigatorState> get legacyNavigatorKey =>
      _legacyNavigatorKey;

  // // ✅ Get current context from go_router
  // static BuildContext? get currentContext =>
  //     AppRouter.router.routerDelegate.navigatorKey.currentContext;

  static ValueNotifier<Locale> localeNotifier = ValueNotifier(
    const Locale('en', 'US'),
  );
  static final ValueNotifier<ThemeMode> themeNotifier =
      ValueNotifier<ThemeMode>(ThemeMode.system);

  static ThemeMode currentThemeMode = ThemeMode.system;
  static const String languageKey = 'app_language';
  static const String themeKey = 'app_theme_mode';

  static ValueNotifier<int> bottomNavigationIndex = ValueNotifier<int>(0);
  static bool isAppLogin = true;
  static bool hasRecentlyReAuthenticate = false;

  static bool isAccountOwner = false;

  // TODO PackageInfo
  static String isBuildNumber = "";
  static String isAppVersion = "";
  static String isVersionName = "";
  static String isAppName = "";
  static String isPackageName = "";

  // TODO App share URL
  static String androidAppLink = '';
  static String privacyPolicy = '';
  static String playStoreLink = '';

  // TODO Shared Key
  static const languageCodeKey = 'languageCode';
  static String selectedLanguageCode = 'en';

  // TODO Print log
  static void printLog(String message) {
    if (kDebugMode) {
      print(message);
    }
  }
}

/* import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:nymradigitalapp/Model/ResponseModel/UserResponseModel.dart';
import 'package:nymradigitalapp/Services/AuthenticationServices.dart';
import 'package:nymradigitalapp/Utils/AppEnums.dart';

class AppGlobal {
  // TODO Global Level Declare
  static ValueNotifier<bool> isInternetAvailable = ValueNotifier<bool>(true);
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static ValueNotifier<Locale> localeNotifier = ValueNotifier(
    const Locale('en', 'US'),
  );
  static final ValueNotifier<ThemeMode> themeNotifier =
      ValueNotifier<ThemeMode>(ThemeMode.system);

  static ThemeMode currentThemeMode = ThemeMode.system;
  static const String languageKey = 'app_language';
  static const String themeKey = 'app_theme_mode';

  static ValueNotifier<int> bottomNavigationIndex = ValueNotifier<int>(0);
  static bool isAppLogin = true;
  static bool hasRecentlyReAuthenticate = false;

  static bool isAccountOwner = false;
  static String get currentUserId =>
      AuthenticationServices().firebaseAuth.currentUser?.uid ?? '';

  static void setAccountOwnership(String? viewingUserId) {
    String? currentUser = currentUserId;
    isAccountOwner = currentUser != null && currentUser == viewingUserId;
  }

  // ✅ Method to set user type dynamically
  static void setAccountUserType(UserType userType) {
    isAccountUserType = userType;
    printLog("🔄 Account User Type set to: $userType");
  }

  // ✅ Method to parse UserType from string
  static UserType parseUserType(String? userTypeString) {
    switch (userTypeString?.toLowerCase()) {
      case 'company':
        return UserType.company;
      case 'individual':
        return UserType.individual;
      default:
        return UserType.individual; // Default fallback
    }
  }

  static bool isPremium = currentSubscription != SubscriptionType.free;
  static SubscriptionType currentSubscription = SubscriptionType.free;

  static UserResponseModel? currentUserProfile;
  // ✅ Method to reset all states (useful for logout)
  static void resetGlobalStates() {
    isAccountOwner = false;
    isAccountUserType = UserType.individual;
    isAppLogin = false;
    isPremium = false;
    printLog("🔄 Global states reset");
  }

  static UserType isAccountUserType = UserType.individual;

  static String userProfileUrl =
      "https://images.pexels.com/photos/27593281/pexels-photo-27593281.jpeg";

  // TODO PackageInfo
  static String isBuildNumber = "";
  static String isAppVersion = "";
  static String isVersionName = "";
  static String isAppName = "";
  static String isPackageName = "";

  // TODO App share URL
  static String androidAppLink = '';
  static String privacyPolicy = '';
  static String playStoreLink = '';

  // TODO Shared Key
  static const languageCodeKey = 'languageCode';
  static String selectedLanguageCode = 'en';

  // TODO Print log
  static void printLog(String message) {
    if (kDebugMode) {
      print(message);
    }
  }
}
 */
