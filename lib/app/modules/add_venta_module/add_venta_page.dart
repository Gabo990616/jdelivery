import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/theme.dart';
import '../../routes/app_pages.dart';
import '../../utils/size_config.dart';
import '../../widgets/common_widgets.dart';
import 'add_venta_controller.dart';

class AddVentaPage extends GetView<AddVentaController> {
  const AddVentaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appBar = AppBar(
      title: Text('Registrar Venta'),
      leading: GestureDetector(
        onTap: () => Get.offAllNamed(Routes.ventas),
        child: Icon(Icons.arrow_back, size: 20.h),
      ),
    );
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) =>
          Get.offAllNamed(Routes.ventas),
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
                  hintText: 'Fecha de venta',
                  selectedDate: controller.selectedDate,
                  dateController: controller.dateController,
                  lastDate: DateTime.now(),
                ),
                SizedBox(height: 24),
                Obx(() {
                  return ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.platosVendidos.length,
                    itemBuilder: (context, index) {
                      final platoVendido = controller.platosVendidos[index];
                      return PlatoWidget(
                        plato: platoVendido.plato,
                        index: index,
                        ventaController: controller,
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
                          title: 'Total de Platos',
                          value: '${controller.totalPlatos}',
                        ),
                        InfoWidget(
                          title: 'Total ingresos',
                          value: '\$${controller.totalIngresos}',
                        ),
                        InfoWidget(
                          title: 'Total costes',
                          value: '\$${controller.totalCostes}',
                        ),
                        const Divider(height: 24),
                        InfoWidget(
                          title: 'Utilidad venta',
                          value: '\$${controller.utility}',
                          valueStyle: AppTextStyles.base.label300.light
                              .copyWith(color: AppColors.success800),
                        ),
                      ],
                    ),
                  );
                }),
                SizedBox(height: 24.h),
                CustomButton(
                  onPressed: () => controller.onTapSave(),
                  text: 'Guardar Venta',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
