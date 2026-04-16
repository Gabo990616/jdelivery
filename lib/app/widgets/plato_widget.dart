import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/theme/theme.dart';
import '../data/repository/repository.dart';
import '../modules/add_venta_module/add_venta_controller.dart';
import '../modules/plato_module/plato_controller.dart';
import '../routes/app_pages.dart';
import '../utils/utils.dart';

class PlatoWidget extends StatelessWidget {
  const PlatoWidget({
    super.key,
    required this.plato,
    required this.index,
    this.dialogs,
    this.platoController,
    this.ventaController,
    this.isFromPlatos = false,
    this.isFromAddVenta = false,
  });

  final Plato plato;
  final int index;
  final Dialogs? dialogs;
  final PlatoController? platoController;
  final AddVentaController? ventaController;

  final bool isFromPlatos;
  final bool isFromAddVenta;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppColors.alertBarInformational,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.restaurant_menu_outlined,
                    color: AppColors.hintTextLabel,
                  ),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plato.name,
                        style: AppTextStyles.base.label200,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 2.h),
                      RichText(
                        text: TextSpan(
                          text: 'Precio: ',
                          style: AppTextStyles.base.label300.light.copyWith(
                            color: AppColors.hintTextLabel,
                          ),
                          children: [
                            TextSpan(
                              text: '\$${plato.price} - ',
                              style: AppTextStyles.base.label300.heavy.copyWith(
                                color: AppColors.hintTextLabel,
                              ),
                            ),
                            TextSpan(
                              text: 'Coste: ',
                              style: AppTextStyles.base.label300.light.copyWith(
                                color: AppColors.hintTextLabel,
                              ),
                            ),
                            TextSpan(
                              text: '\$${plato.cost}',
                              style: AppTextStyles.base.label300.heavy.copyWith(
                                color: AppColors.hintTextLabel,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  if (isFromPlatos) ...[
                    GestureDetector(
                      child: Icon(Icons.edit, color: AppColors.warning500),
                      onTap: () {
                        Get.toNamed(Routes.addPlato, arguments: index);
                      },
                    ),
                    SizedBox(width: 12.w),
                    GestureDetector(
                      child: Icon(
                        Icons.delete_forever,
                        color: AppColors.errorNotFound,
                      ),
                      onTap: () {
                        dialogs!.showYesOrNoDialog(
                          title: 'Eliminar Plato ${plato.name}',
                          content:
                              '¿Estás seguro de que deseas eliminar este plato?',
                          onTapYes: () {
                            platoController!.removePlato(id: index);
                            Get.back();
                          },
                          onTapNo: () => Get.back(),
                        );
                      },
                    ),
                  ],
                  if (isFromAddVenta) ...[
                    GestureDetector(
                      child: Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          gradient: LinearGradient(
                            colors: [
                              AppColors.warning800,
                              AppColors.warning500,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Icon(Icons.remove, color: AppColors.neutral0),
                      ),
                      onTap: () => ventaController!.decreaseCantidad(index),
                    ),
                    SizedBox(width: 8.w),
                    Text('${ventaController!.platosVendidos[index].cantidad}'),
                    SizedBox(width: 8.w),
                    GestureDetector(
                      child: Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          gradient: LinearGradient(
                            colors: [
                              AppColors.primary800,
                              AppColors.primary500,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Icon(Icons.add, color: AppColors.neutral0),
                      ),
                      onTap: () => ventaController!.addCantidad(index),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
      ],
    );
  }
}
