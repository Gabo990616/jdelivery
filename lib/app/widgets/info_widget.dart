import 'package:flutter/material.dart';

import '../core/theme/theme.dart';

class InfoWidget extends StatelessWidget {
  const InfoWidget({
    super.key,
    required this.title,
    required this.value,
    this.valueStyle,
  });

  final String title;
  final String value;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.base.label300),
        Text(value, style: valueStyle ?? AppTextStyles.base.label300.light),
      ],
    );
  }
}
