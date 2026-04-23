import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jdelivery/app/utils/utils.dart';

import '../../core/theme/theme.dart';
import '../../routes/routes.dart';
import '../../widgets/common_widgets.dart';
import 'add_compra_controller.dart';

class AddCompraPage extends GetView<AddCompraController> {
  const AddCompraPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appBar = AppBar(
      title: Text('Registrar Compra'),
      leading: GestureDetector(
        onTap: () => Get.offAllNamed(Routes.compras),
        child: Icon(Icons.arrow_back, size: 20.h),
      ),
    );
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) => Get.offAllNamed(Routes.compras),
      child: Scaffold(
        backgroundColor: AppColors.alternativeScaffold,
        appBar: appBar,
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomDatePicker(
                  hintText: 'Fecha de compra',
                  selectedDate: controller.selectedDate,
                  dateController: controller.dateController,
                  lastDate: DateTime.now(),
                ),
                SizedBox(height: 24),
                Obx(() {
                  return ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.productosComprados.length,
                    itemBuilder: (context, index) {
                      final productoComprado =
                          controller.productosComprados[index];
                      return ProductWidget(
                        producto: productoComprado.producto,
                        index: index,
                        compraController: controller,
                        isFromAddVenta: true,
                      );
                    },
                  );
                }),
                SizedBox(height: 24.h),
                Obx(() {
                  return Container(
                    padding: EdgeInsets.all(20.h),
                    decoration: BoxDecoration(
                      color: AppColors.neutral0,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Column(
                      children: [
                        InfoWidget(
                          title: 'Total de Productos',
                          value: '${controller.totalProductos}',
                        ),

                        InfoWidget(
                          title: 'Total costes',
                          value: '\$${controller.totalCostes}',
                        ),
                      ],
                    ),
                  );
                }),
                SizedBox(height: 24.h),
                CustomButton(
                  onPressed: () => controller.onTapSave(),
                  text: 'Guardar Compra',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
