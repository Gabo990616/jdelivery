import 'package:flutter/material.dart';

import '../core/theme/theme.dart';
import '../utils/size_config.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.iconData,
    this.colors,
    this.isDesingInverse = false,
    this.textColor,
    this.style,
    this.padding,
    this.height,
    this.border,
    this.color,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final IconData? iconData;
  final List<Color>? colors;
  final String text;
  final bool isDesingInverse;
  final Color? textColor;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final BoxBorder? border;
  final Color? color;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 48.h,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? AppColors.surfaceBrandLight,
        borderRadius: BorderRadius.circular(12.r),
        border: border,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isDesingInverse && iconData != null) ...[
                  Icon(iconData, color: textColor),
                ],
                SizedBox(width: 8.w),
                if (isLoading)
                  SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        textColor ?? AppColors.textIconPrimaryDarkBackground,
                      ),
                    ),
                  )
                else
                  Flexible(
                    child: Text(
                      text,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.base.button100.copyWith(
                        color:
                            textColor ??
                            AppColors.textIconPrimaryDarkBackground,
                      ),
                    ),
                  ),
                if (!isDesingInverse && iconData != null) ...[
                  SizedBox(width: 8.w),
                  Icon(iconData, color: textColor),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
