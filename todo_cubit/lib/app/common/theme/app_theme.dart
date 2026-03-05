import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppTheme {
  AppTheme._();
  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.light(
      primary: AppColors.purple,
      surface: AppColors.white,
      onSurface: AppColors.black,
    ),
  );

  static ThemeData get dark => ThemeData(
    colorScheme: ColorScheme.dark(
      primary: AppColors.purple,
      surface: Color(0xFF1E1E1E),
      onSurface: Colors.grey.shade500,
    ),
  );
}
