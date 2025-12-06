import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:rasta_ai/style/app_theme.dart';

class CustomSpinKitCircle extends StatelessWidget {
  final double size;
  final bool isLoading;
  final Widget child;

  const CustomSpinKitCircle({
    super.key,
    this.size = 50,
    this.isLoading = false,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return child;
    return Container(
      alignment: Alignment.center,
      child: ShaderMask(
        shaderCallback: (bounds) {
          return AppTheme.gradientButton.createShader(
            Rect.fromLTWH(0, 0, bounds.width, bounds.height),
          );
        },
        child: SpinKitCircle(color: AppTheme.categoryBusiness, size: size),
      ),
    );
  }
}
