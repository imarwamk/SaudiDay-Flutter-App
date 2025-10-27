import 'package:SaudiDay/core/configs/theme/app_colors.dart';
import 'package:flutter/material.dart';

class BackgroundApp extends StatelessWidget {
  final Widget child;
  const BackgroundApp({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    final gradientColors = brightness == Brightness.dark
        ? [AppColors.backgroundDark, AppColors.backgroundDark, Colors.black]
        : [AppColors.backgroundLight, AppColors.lightContainer, Colors.black];

    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: gradientColors,
        ),
      ),
      child: SafeArea(child: child),
    );
  }
}


class ImageBg extends StatelessWidget {
    final Widget child;

  const ImageBg({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.transparent, 
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              isDark
                ? 'assets/item_img/Group 49.png'
                : 'assets/item_img/Group 48.png',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: child,
      ),
    );
  }
}
