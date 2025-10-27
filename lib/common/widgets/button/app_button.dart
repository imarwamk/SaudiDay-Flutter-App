import 'package:SaudiDay/core/configs/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final IconData iconData;
  final VoidCallback? onPressed;
  const AppButton({super.key, required this.onPressed, required this.iconData});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50 ,
      decoration: BoxDecoration(
        gradient: AppColors.greenGradient,
        border: Border.all(
          color: Colors.transparent,
          width: 1
        ),
        borderRadius: BorderRadius.circular(20)
              ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: onPressed,
        child: Icon(iconData),
      ),
    );
  }
}
