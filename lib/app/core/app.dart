import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/routes.dart';
import '../utils/utils.dart';
import 'theme/theme.dart';

class JDeliveryApp extends StatelessWidget {
  JDeliveryApp({super.key});
  final dialogs = Dialogs();
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return SafeArea(
      top: false,
      child: GestureDetector(
        onTap: () {
          Get.focusScope!.unfocus();
          dialogs.dismissSnackbar();
        },
        child: GetMaterialApp(
          useInheritedMediaQuery: true,
          locale: const Locale('en'),
          supportedLocales: const [Locale('en')],
          title: 'JDelivery',
          debugShowCheckedModeBanner: false,
          theme: AppThemes.themeData,
          initialRoute: Routes.initial,
          getPages: AppPages.routes,
          initialBinding: GlobalBindings(),
        ),
      ),
    );
  }
}
