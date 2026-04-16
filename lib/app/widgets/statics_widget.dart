import 'package:flutter/material.dart';

import '../core/theme/theme.dart';
import '../utils/size_config.dart';

class StaticsWidget extends StatelessWidget {
  const StaticsWidget({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
  });
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.neutral0,
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.all(12.w),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: iconColor.withAlpha(30),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Icon(icon, color: iconColor),
            ),
            Text(title, style: AppTextStyles.base.paragraph400.heavy),
            Text(
              value,
              style: AppTextStyles.base.label400.heavy.copyWith(
                color: iconColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
