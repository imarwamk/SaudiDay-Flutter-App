import 'dart:ui';
import 'package:SaudiDay/common/helpers/is_dark_mode.dart';
import 'package:SaudiDay/presentation/choose_mode/bloc/theme_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChooseMode extends StatelessWidget {
  const ChooseMode({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final isDark = context.isDarkMode; 
        return GestureDetector(
          onTap: () {
            context.read<ThemeCubit>().updateTheme(
                isDark ? ThemeMode.light : ThemeMode.dark);
          },
          child: ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  border: Border.all(
                    color:  Colors.white,
                    width: 0.8,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isDark
                      ? CupertinoIcons.sun_min_fill
                      : CupertinoIcons.moon,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
