import 'package:SaudiDay/core/configs/theme/app_colors.dart';
import 'package:SaudiDay/presentation/choose_mode/bloc/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) {
        final isDark = mode == ThemeMode.dark;
        final bgColor = isDark
            ? AppColors.backgroundDark
            : AppColors.backgroundLight;
        final textColor = isDark
            ? AppColors.textDarkPrimary
            : AppColors.textLightPrimary;
        return AppBar(
          centerTitle: true,
          backgroundColor: bgColor,
          iconTheme: IconThemeData(
            color: isDark ? Colors.white : AppColors.accent,
          ),
          title: Text(
            title,
            style: GoogleFonts.reemKufi(
              color: textColor,
              fontWeight: FontWeight.w500,
              fontSize: 25,
            ),
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
