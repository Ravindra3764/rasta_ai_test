import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rasta_ai/network/InternetChecker.dart';
import 'package:rasta_ai/utils/app_global.dart';
import 'package:rasta_ai/view/Home/homepage.dart';
import 'package:rasta_ai/view/SplashScreen/splash_screen.dart';
import 'package:rasta_ai/view/add_course/add_course.dart';
import 'package:responsive_framework/responsive_framework.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await dotenv.load(fileName: '.env');
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  InternetChecker().startMonitoring();
  // await SharedPreferencesHelper().init();

  // await PushNotificationService.initialize();
  // await HiveHelper().init();
  // await AppTheme.initTheme();

  // Locale locale = await getLocale();
  // AppGlobal.localeNotifier.value = locale;

  runApp(MyApp());

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    InternetChecker().startMonitoring();
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: ValueListenableBuilder<Locale>(
        valueListenable: AppGlobal.localeNotifier,
        builder: (context, locale, child) {
          return ValueListenableBuilder<ThemeMode>(
            valueListenable: AppGlobal.themeNotifier,
            builder: (context, value, child) {
              return MaterialApp(
                // routerConfig: AppRouter.router,
                navigatorKey: AppGlobal.navigatorKey,
                title: "Rasta Ai",
                debugShowCheckedModeBanner: false,
                // theme: AppTheme.getLightTheme(),
                // darkTheme: AppTheme.getDarkTheme(),
                // themeMode: AppTheme.getThemeMode(),
                supportedLocales: const [
                  Locale('en', 'US'),
                  Locale('hi', 'IN'),
                  Locale('es', 'ES'),
                ],
                // routerConfig: AppRouter.router,
                /*    localizationsDelegates: const [
                  AppLocalization.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ], */
                localeResolutionCallback: (locale, supportedLocales) {
                  for (var supportedLocale in supportedLocales) {
                    if (supportedLocale.languageCode == locale!.languageCode &&
                        supportedLocale.countryCode == locale.countryCode) {
                      return supportedLocale;
                    }
                  }
                  return supportedLocales.first;
                },
                locale: locale,
                builder: (context, child) => ResponsiveBreakpoints(
                  breakpoints: const [
                    Breakpoint(start: 0, end: 450, name: 'MOBILE'),
                    Breakpoint(start: 451, end: 800, name: 'TABLET'),
                    Breakpoint(start: 801, end: 1920, name: 'DESKTOP'),
                    Breakpoint(start: 1921, end: double.infinity, name: '4K'),
                  ],
                  child: child!,
                ),
                home: SplashScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
