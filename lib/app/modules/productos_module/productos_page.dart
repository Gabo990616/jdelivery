import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import '../../routes/app_pages.dart';
import '../../utils/utils.dart';
import '../../widgets/common_widgets.dart';
import 'productos_controller.dart';

class ProductosPage extends GetView<ProductosController> {
  const ProductosPage({super.key});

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
          title: Text('Listado de Productos'),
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
                onPressed: () => Get.toNamed(Routes.addProducto),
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
                    itemCount: controller.products.length,
                    itemBuilder: (context, index) {
                      final producto = controller.products[index];
                      return ProductWidget(
                        producto: producto,
                        dialogs: dialogs,
                        index: index,
                        productController: controller,
                        isFromProductos: true,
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
