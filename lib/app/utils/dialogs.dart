import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/theme/theme.dart';
import 'size_config.dart';

enum SnackbarType { error, success, warning }

class Dialogs {
  Dialogs();

  Future<void> showLoadingDialog() async {
    dismissSnackbar();
    Get.focusScope?.unfocus();
    if (Get.isDialogOpen ?? false) Get.back();
    await Get.dialog(
      PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) => Future.value(false),
        child: Center(child: CircularProgressIndicator()),
      ),
      barrierDismissible: false,
      barrierColor: AppThemes.themeData.primaryColor.withAlpha(51),
      useSafeArea: true,
    );
  }

  void dismissLoadingDialog() {
    if (Get.isDialogOpen == true) {
      Get.close(1);
    }
  }

  SnackbarController showMySnackbar({
    required final String title,
    required final String body,
    final int? duration,
    required final SnackbarType type,
    final Function(GetSnackBar)? onTap,
  }) {
    Color textColor, backgroundColor;
    Widget icon;
    if (type == SnackbarType.error) {
      textColor = AppColors.danger700;
      backgroundColor = AppColors.danger100;
      icon = const Icon(Icons.error_sharp, color: AppColors.danger700);
    } else if (type == SnackbarType.warning) {
      textColor = AppColors.warning700;
      backgroundColor = AppColors.warning100;
      icon = const Icon(
        Icons.notification_important_rounded,
        color: AppColors.warning700,
      );
    } else {
      textColor = AppColors.success700;
      backgroundColor = AppColors.success100;
      icon = const Icon(Icons.check, color: AppColors.success700);
    }
    return Get.showSnackbar(
      GetSnackBar(
        messageText: Column(
          children: [
            Container(
              alignment: Alignment.center,
              child: Text(
                title,
                style: AppTextStyles.base.label400.copyWith(color: textColor),
              ),
            ),
            Text(
              body,
              style: AppTextStyles.base.label400.light.copyWith(
                color: AppColors.textIconPrimaryWhiteBackground,
              ),
            ),
          ],
        ),
        margin: EdgeInsets.all(20.h),
        borderRadius: 24.r,
        backgroundColor: backgroundColor,
        icon: icon,
        snackPosition: SnackPosition.BOTTOM,
        animationDuration: const Duration(milliseconds: 700),
        mainButton: Padding(padding: EdgeInsets.only(right: 8.w)),
        onTap: onTap,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void dismissSnackbar() {
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }
  }

  void showYesOrNoDialog({
    required final String title,
    required final String content,
    final VoidCallback? onTapNo,
    final String? negativeButtonText,
    final String? neutralButtonText,
    final VoidCallback? onTapYes,
    final String? positiveButtonText,
    final bool showNeutralButton = false,
    final VoidCallback? onTapNeutral,
    final bool showThirdButton = false,
    final VoidCallback? onTapThird,
    final String? thirdButtonText,
    final bool hideYesButton = false,
    final ButtonStyle? thirdButtonStyle,
  }) {
    Get.dialog(
      PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) => Future.value(false),
        child: Center(
          child: AlertDialog(
            title: Text(title),
            content: Text(content),
            actions: <Widget>[
              if (showNeutralButton)
                TextButton(
                  onPressed: onTapNeutral ?? Get.back,
                  child: Text(neutralButtonText ?? 'Ok'),
                )
              else ...[
                TextButton(
                  onPressed: onTapNo,
                  child: Text(negativeButtonText ?? 'No'),
                ),
                TextButton(
                  onPressed: onTapYes,
                  child: Text(positiveButtonText ?? 'Yes'),
                ),
                if (showThirdButton) ...[
                  TextButton(
                    onPressed: onTapThird,
                    style: thirdButtonStyle,
                    child: Text(thirdButtonText ?? 'Maybe'),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
      barrierDismissible: false,
      barrierColor: AppThemes.themeData.primaryColor.withAlpha(100),
      useSafeArea: true,
    );
  }

  SnackbarController showConnectionSnackBar({required bool isConnected}) {
    return Get.showSnackbar(
      GetSnackBar(
        messageText: Text(
          isConnected ? 'You are back online' : 'You are offline',
          style: AppTextStyles.base.label200,
          textAlign: TextAlign.center,
        ),
        snackPosition: SnackPosition.TOP,
        backgroundColor: isConnected
            ? AppColors.alertBarSuccess
            : AppColors.alertBarCritical,
        duration: const Duration(seconds: 2),
        snackStyle: SnackStyle.GROUNDED,
      ),
    );
  }
}
