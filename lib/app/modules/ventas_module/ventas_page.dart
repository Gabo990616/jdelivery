import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/theme.dart';
import '../../routes/app_pages.dart';
import '../../utils/utils.dart';
import '../../widgets/common_widgets.dart';
import 'ventas_controller.dart';

class VentasPage extends GetView<VentasController> {
  const VentasPage({super.key});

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
          title: Text('Listado de Ventas'),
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
                onPressed: () => Get.toNamed(Routes.addVenta),
                icon: Icon(Icons.add, color: AppColors.neutral0, size: 24.h),
              ),
            ),
          ],
        ),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            children: [
              Obx(() {
                return Expanded(
                  child: ListView.builder(
                    itemCount: controller.ventas.length,
                    itemBuilder: (context, index) {
                      final venta = controller.ventas[index];
                      final totalVenta = venta.venta;
                      final colorVenta = totalVenta > 25000
                          ? AppColors.success700
                          : totalVenta > 16000
                          ? AppColors.warning500
                          : AppColors.errorNotFound;
                      return GestureDetector(
                        onTap: () => controller.onTapVenta(index),
                        child: Container(
                          padding: EdgeInsets.all(12.w),
                          margin: EdgeInsets.symmetric(vertical: 8.h),
                          decoration: BoxDecoration(
                            color: AppColors.neutral0,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border(
                              left: BorderSide(color: colorVenta, width: 4.w),
                            ),
                          ),
                          child: Obx(() {
                            return Column(
                              children: [
                                Row(
                                  children: [
                                    SizedBox(width: 8.w),
                                    Icon(
                                      Icons.point_of_sale,
                                      color: colorVenta,
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              VentaInfoWidget(
                                                title: 'Total Venta',
                                                value: controller.functions
                                                    .moneyFormatter(
                                                      venta.venta,
                                                    ),
                                                valueColor:
                                                    AppColors.success700,
                                              ),
                                              VentaInfoWidget(
                                                title: 'Total costo',
                                                value: controller.functions
                                                    .moneyFormatter(
                                                      venta.costo,
                                                    ),
                                                valueColor:
                                                    AppColors.errorNotFound,
                                              ),
                                              VentaInfoWidget(
                                                title: 'Salario',
                                                value: controller.functions
                                                    .moneyFormatter(
                                                      venta.salario,
                                                    ),
                                                valueColor:
                                                    AppColors.primary600,
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 8),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              VentaInfoWidget(
                                                title: 'Otros',
                                                value: controller.functions
                                                    .moneyFormatter(
                                                      venta.otros,
                                                    ),
                                                valueColor:
                                                    AppColors.primary700,
                                              ),
                                              VentaInfoWidget(
                                                title: 'Utilidad',
                                                value: controller.functions
                                                    .moneyFormatter(
                                                      venta.utilidad,
                                                    ),
                                                valueColor: AppColors.primary700
                                                    .withRed(150),
                                              ),
                                              VentaInfoWidget(
                                                title: 'Fecha',
                                                value: venta.dia,
                                                valueColor:
                                                    AppColors.neutral1000,
                                                icon: Icons.date_range,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                if (controller.showVenta[index]) ...[
                                  SizedBox(height: 12.h),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: TextButton.icon(
                                          label: Text('Editar'),
                                          icon: Icon(Icons.edit),
                                          onPressed: () {
                                            debugPrint('remove');
                                            Get.toNamed(
                                              Routes.addVenta,
                                              arguments: index,
                                            );
                                          },
                                          style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStatePropertyAll(
                                                  AppColors.warning500,
                                                ),
                                            foregroundColor:
                                                WidgetStatePropertyAll(
                                                  AppColors.neutral0,
                                                ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      Expanded(
                                        child: TextButton.icon(
                                          label: Text('Eliminar'),
                                          icon: Icon(Icons.delete_forever),
                                          onPressed: () {
                                            debugPrint('remove');
                                            dialogs.showYesOrNoDialog(
                                              title:
                                                  'Eliminar Venta ${venta.dia}',
                                              content:
                                                  '¿Estás seguro de que deseas eliminar esta venta?',
                                              onTapYes: () {
                                                controller.removeVenta(
                                                  id: index,
                                                );
                                                Get.back();
                                              },
                                              onTapNo: () => Get.back(),
                                            );
                                          },
                                          style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStatePropertyAll(
                                                  AppColors.errorNotFound,
                                                ),
                                            foregroundColor:
                                                WidgetStatePropertyAll(
                                                  AppColors.neutral0,
                                                ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            );
                          }),
                        ),
                      );
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
