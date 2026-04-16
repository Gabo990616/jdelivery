import 'package:flutter/material.dart';
import '../core/theme/theme.dart';
import '../utils/size_config.dart';

class VentaInfoWidget extends StatelessWidget {
  const VentaInfoWidget({
    super.key,
    required this.title,
    required this.value,
    required this.valueColor,
    this.icon,
  });

  final String title;
  final String value;
  final Color valueColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.base.label300.light),
            Text(
              value,
              style: AppTextStyles.base.label300.heavy.copyWith(
                color: valueColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
