import 'package:flutter/material.dart';

import '../core/theme/theme.dart';
import '../utils/size_config.dart';

class SectionSelectorWidget extends StatelessWidget {
  SectionSelectorWidget({
    super.key,
    required this.gradientColors,
    required this.iconColor,
    required this.title,
    required this.subTitle,
    required this.icon,
    required this.onTap,
  });

  final List<Color> gradientColors;
  final Color iconColor;
  final String title;
  final String subTitle;
  final IconData icon;
  final double maxWidth = SizeConfig.screenWidth;
  final Function onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        width: maxWidth * 0.45,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.neutral0,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, color: iconColor, size: 24.h),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                 mainAxisAlignment: MainAxisAlignment.center ,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.base.paragraph300.heavy.copyWith(
                      color: AppColors.neutral0,
                    ),
                  ),
                  Text(
                    subTitle,
                    style: AppTextStyles.base.paragraph400.light.copyWith(
                      color: AppColors.neutral0,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 24,
              height: 24,
              padding: EdgeInsets.all(4.h),
              decoration: BoxDecoration(
                color: AppColors.neutral0,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(Icons.arrow_forward_ios, color: iconColor, size: 16),
            ),
          ],
        ),
      ),
    );
  }
}
