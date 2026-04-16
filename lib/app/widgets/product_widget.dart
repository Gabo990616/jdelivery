import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/theme/theme.dart';
import '../modules/add_compra_module/add_compra_controller.dart';
import '../modules/productos_module/productos_controller.dart';
import '../data/repository/productos.dart';
import '../routes/app_pages.dart';
import '../utils/utils.dart';

class ProductWidget extends StatelessWidget {
  const ProductWidget({
    super.key,
    required this.producto,
    required this.index,
    this.dialogs,
    this.productController,
    this.compraController,
    this.isFromProductos = false,
    this.isFromAddVenta = false,
  });

  final Producto producto;
  final int index;
  final Dialogs? dialogs;
  final ProductosController? productController;
  final AddCompraController? compraController;

  final bool isFromProductos;
  final bool isFromAddVenta;

  @override
  Widget build(BuildContext context) {
    final functions = Functions();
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
                  Icon(Icons.kitchen, color: AppColors.hintTextLabel),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        producto.name,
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
                              text: functions.moneyFormatter(producto.precio),
                              style: AppTextStyles.base.label300.heavy.copyWith(
                                color: AppColors.hintTextLabel,
                              ),
                            ),
                            TextSpan(
                              text: ' / ',
                              style: AppTextStyles.base.label300.light.copyWith(
                                color: AppColors.hintTextLabel,
                              ),
                            ),
                            TextSpan(
                              text: producto.unidad,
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
                  if (isFromProductos) ...[
                    GestureDetector(
                      child: Icon(Icons.edit, color: AppColors.warning500),
                      onTap: () {
                        Get.toNamed(Routes.addProducto, arguments: index);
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
                          title: 'Eliminar Producto ${producto.name}',
                          content:
                              '¿Estás seguro de que deseas eliminar este producto?',
                          onTapYes: () {
                            productController!.removeProduct(id: index);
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
                      onTap: () => compraController!.decreaseCantidad(index),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      '${compraController!.productosComprados[index].cantidad}',
                    ),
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
                      onTap: () => compraController!.addCantidad(index),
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
