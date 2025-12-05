import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rasta_ai/helpers/AssetsHelper.dart';
import 'package:rasta_ai/style/app_theme.dart';
import 'package:rasta_ai/view/SplashScreen/splash_viewmodel.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SplashViewModel splashViewModel = SplashViewModel();

  @override
  void initState() {
    splashViewModel.init(context: context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => splashViewModel,
      child: Consumer(
        builder: (context, viewModel, child) {
          return Scaffold(
            body: Center(
              child: CircleAvatar(
                backgroundColor: AppTheme.background,
                // backgroundColor: AppTheme.getBackgroundColor(context),
                radius: 80,
                child: AssetsHelper.getSVGIcon("logo.svg"),
              ),
            ),
          );
        },
      ),
    );
  }
}
