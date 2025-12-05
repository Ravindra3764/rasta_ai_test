import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:rasta_ai/utils/app_global.dart';

class NavigatorHelper {
  BuildContext? get _context {
    return AppGlobal.navigatorKey.currentContext ??
        AppGlobal.legacyNavigatorKey.currentContext;
  }

  Future<dynamic> add(Widget screen) {
    return Future.delayed(Duration.zero, () {
      final context = _context;
      if (context == null) {
        AppGlobal.printLog('❌ No context available for navigation');
        return Future.value(null);
      }

      if (Platform.isIOS) {
        return Navigator.push(
          context,
          CupertinoPageRoute(builder: (_) => screen),
        );
      }

      return Navigator.push(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (context, animation, secondaryAnimation) => screen,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final slideIn = Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.ease));
            return SlideTransition(position: slideIn, child: child);
          },
        ),
      );
    });
  }

  void replace(Widget screen) {
    Future.delayed(Duration.zero, () {
      final context = _context;
      if (context == null) {
        AppGlobal.printLog('❌ No context available for navigation');
        return;
      }

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (context, animation, secondaryAnimation) => screen,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final slideIn = Tween<Offset>(
              begin: const Offset(-1.0, 0.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.ease));

            final slideOut =
                Tween<Offset>(
                  begin: Offset.zero,
                  end: const Offset(1.0, 0.0),
                ).animate(
                  CurvedAnimation(
                    parent: secondaryAnimation,
                    curve: Curves.ease,
                  ),
                );

            return SlideTransition(
              position: animation.status == AnimationStatus.reverse
                  ? slideOut
                  : slideIn,
              child: child,
            );
          },
        ),
      );
    });
  }

  void pop([dynamic result]) {
    Future.delayed(Duration.zero, () {
      final context = _context;
      if (context == null) {
        AppGlobal.printLog('❌ No context available for navigation');
        return;
      }

      if (Navigator.canPop(context)) {
        Navigator.pop(context, result);
      }
    });
  }

  Future<T?> pushWithSlide<T>(Widget screen) {
    return Future.delayed(Duration.zero, () {
      final context = _context;
      if (context == null) {
        AppGlobal.printLog('❌ No context available for navigation');
        return Future.value(null);
      }

      return Navigator.push<T>(
        context,
        PageRouteBuilder<T>(
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (context, animation, secondaryAnimation) => screen,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final slideIn = Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.ease));
            return SlideTransition(position: slideIn, child: child);
          },
        ),
      );
    });
  }

  // ✅ New go_router methods (optional - for future use)
  /* void goToProfile(String userid) {
    final context = _context;
    if (context != null) {
      GoRouter.of(context).push('/profile/$userid');
    }
  }

  void goToPost(String postId) {
    final context = _context;
    if (context != null) {
      GoRouter.of(context).push('/post/$postId');
    }
  }

  void goToHome() {
    final context = _context;
    if (context != null) {
      GoRouter.of(context).go('/home');
    }
  }

  void goToWelcome() {
    final context = _context;
    if (context != null) {
      GoRouter.of(context).go('/welcome');
    }
  }

  void goToLogin() {
    final context = _context;
    if (context != null) {
      GoRouter.of(context).go('/login');
    }
  }

  void goToQuestion({required String displayName}) {
    final context = _context;
    if (context != null) {
      GoRouter.of(context).go('/question/${displayName.toString()}');
    }
  }

  void goToSplash() {
    final context = _context;
    if (context != null) {
      GoRouter.of(context).go('/splash');
    }
  }

  void goToBringsScreen({bool isFromSocialLogin = false}) {
    final context = _context;
    if (context != null) {
      GoRouter.of(
        context,
      ).go('/BringsScreen?isFromSocialLogin=$isFromSocialLogin');
    }
  }

  void goBack({String route = '/home'}) {
    final context = _context;
    if (context == null) {
      AppGlobal.printLog('❌ No context available for goBack');
      return;
    }

    // Check if we can pop with GoRouter
    if (GoRouter.of(context).canPop()) {
      GoRouter.of(context).pop();
    }
    // Check if we can pop with regular Navigator
    else if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
    // If nothing to pop, go to home
    else {
      AppGlobal.printLog('⚠️ No route to pop, navigating to home');
      context.go(route);
    }
  } */
}
