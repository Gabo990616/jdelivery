import 'package:flutter/material.dart';

import '../../utils/size_config.dart';

class AppTextStyles {
  static TextStyle base = TextStyle(
    fontFamily: 'Noto Sans',
    fontSize: 12.sp,
    fontWeight: FontWeight.normal,
  );
}

extension AppFontWeight on TextStyle {
  /// FontWeight.w400
  TextStyle get light => copyWith(fontWeight: FontWeight.w400);

  /// FontWeight.w700
  TextStyle get heavy => copyWith(fontWeight: FontWeight.w700);
}

extension AppTextStyle on TextStyle {
  TextStyle get headline100 => copyWith(fontSize: 36.sp, letterSpacing: -1);
  TextStyle get headline200 => copyWith(fontSize: 24.sp, letterSpacing: -1);
  TextStyle get headline300 => copyWith(fontSize: 20.sp, letterSpacing: -1);
  TextStyle get paragraph100 => copyWith(fontSize: 16.sp);
  TextStyle get paragraph200 => copyWith(fontSize: 14.sp);
  TextStyle get paragraph300 => copyWith(fontSize: 12.sp);
  TextStyle get paragraph400 => copyWith(fontSize: 10.sp);
  TextStyle get paragraph500 => copyWith(fontSize: 8.sp);
  TextStyle get paragraph600 => copyWith(fontSize: 6.sp);
  TextStyle get button100 => copyWith(
    fontSize: 16.sp,
    letterSpacing: 0.32,
    fontWeight: FontWeight.w600,
  );
  TextStyle get button200 => copyWith(
    fontSize: 12.sp,
    letterSpacing: 0.24,
    fontWeight: FontWeight.w600,
  );
  TextStyle get label100 => copyWith(
    fontSize: 16.sp,
    letterSpacing: 0.32,
    fontWeight: FontWeight.w600,
  );
  TextStyle get label200 => copyWith(
    fontSize: 14.sp,
    letterSpacing: 0.28,
    fontWeight: FontWeight.w600,
  );
  TextStyle get label300 => copyWith(
    fontSize: 12.sp,
    letterSpacing: 0.24,
    fontWeight: FontWeight.w600,
  );

  TextStyle get label400 => copyWith(
    fontSize: 10.sp,
    letterSpacing: 0.20,
    fontWeight: FontWeight.w600,
  );
}

extension AppTextMode on TextStyle {
  TextStyle get lightMode =>
      copyWith(color: const Color.fromRGBO(34, 45, 58, 1));
  TextStyle get darkMode => copyWith(color: Colors.white);
}
