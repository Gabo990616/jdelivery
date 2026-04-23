import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/theme.dart';
import '../../routes/routes.dart';
import '../../utils/utils.dart';
import '../../widgets/plato_widget.dart';
import 'plato_controller.dart';

class PlatoPage extends GetView<PlatoController> {
  const PlatoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dialogs = Dialogs();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) =>
          Get.offAllNamed(Routes.dashboard),
      child: Scaffold(
        backgroundColor: AppColors.alternativeScaffold,
        appBar: AppBar(
          title: Text('Listado de Platos'),
          leading: GestureDetector(
            onTap: () => Get.offAllNamed(Routes.dashboard),
            child: Icon(Icons.arrow_back, size: 20.h),
          ),
          actions: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary800, AppColors.primary500],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24.r),
              ),
              margin: EdgeInsets.only(right: 16.w),
              child: IconButton(
                onPressed: () => Get.toNamed(Routes.addPlato),
                icon: Icon(Icons.add, color: AppColors.neutral0, size: 24.h),
              ),
            ),
          ],
        ),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            children: [
              Expanded(
                child: Obx(() {
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.platos.length,
                    itemBuilder: (context, index) {
                      final plato = controller.platos[index];
                      return PlatoWidget(
                        plato: plato,
                        dialogs: dialogs,
                        index: index,
                        platoController: controller,
                        isFromPlatos: true,
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
