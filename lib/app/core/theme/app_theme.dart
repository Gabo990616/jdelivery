import 'package:flutter/material.dart';
import 'package:jdelivery/app/core/theme/theme.dart';

class AppThemes {
  static final ThemeData themeData = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: AppColors.primary100,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scaffoldBackgroundColor: AppColors.neutral0,
  );
}
