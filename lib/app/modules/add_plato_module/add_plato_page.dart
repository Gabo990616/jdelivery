import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/theme.dart';
import '../../routes/routes.dart';
import '../../utils/size_config.dart';
import '../../widgets/common_widgets.dart';
import 'add_plato_controller.dart';

class AddPlatoPage extends GetView<AddPlatoController> {
  const AddPlatoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) =>
          Get.offAllNamed(Routes.platos),
      child: Scaffold(
        backgroundColor: AppColors.alternativeScaffold,
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () => Get.offAllNamed(Routes.platos),
            child: Icon(Icons.arrow_back, size: 20.h),
          ),
          title: Text(
            controller.isEditing.value ? 'Modificar Plato' : 'Añadir Plato',
            style: AppTextStyles.base.headline300.heavy,
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28.r),
                  gradient: LinearGradient(
                    colors: [AppColors.primary800, AppColors.primary600],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary400,
                      blurRadius: 24.r,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: AppColors.neutral0.withAlpha(40),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Icon(
                        Icons.restaurant_menu_rounded,
                        color: Colors.white,
                        size: 24.h,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.isEditing.value
                                ? controller.nameController.text
                                : 'Nuevo plato',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            controller.isEditing.value
                                ? 'Modifica el nombre, precio y coste de producción.'
                                : 'Agrega el nombre, precio y coste de producción.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13.5,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Form(
                key: controller.formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppTextField(
                      controller: controller.nameController,
                      prefixIcon: Icon(
                        Icons.fastfood_rounded,
                        color: AppColors.hintTextLabel,
                      ),
                      hintText: "Nombre del Plato",
                      validator: controller.functions.nonOptionalNameValidator,
                    ),
                    SizedBox(height: 16.h),
                    AppTextField(
                      controller: controller.costController,
                      prefixIcon: Icon(
                        Icons.receipt_long_rounded,
                        color: AppColors.hintTextLabel,
                      ),
                      keyboardType: TextInputType.number,
                      hintText: "Coste de Producción",
                      validator: controller.functions.nonOptionalNameValidator,
                      onChanged: (_) => controller.calculatePrice(),
                    ),
                    SizedBox(height: 16.h),
                    AppTextField(
                      controller: controller.priceController,
                      prefixIcon: Icon(
                        Icons.attach_money_rounded,
                        color: AppColors.hintTextLabel,
                      ),
                      keyboardType: TextInputType.number,
                      hintText: "Precio",
                      validator: controller.functions.nonOptionalNameValidator,
                      onChanged: (_) => controller.calculateUtility(),
                    ),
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
                              title: 'Salario por Plato',
                              value: '\$${controller.salary}',
                            ),
                            InfoWidget(
                              title: 'Otros Gastos',
                              value: '\$${controller.salary}',
                            ),
                            const Divider(height: 24),
                            InfoWidget(
                              title: 'Utilidad',
                              value: '\$${controller.utility}',
                              valueStyle: AppTextStyles.base.label300.light
                                  .copyWith(color: AppColors.success800),
                            ),
                          ],
                        ),
                      );
                    }),
                    SizedBox(height: 16.h),
                    CustomButton(
                      onPressed: () => controller.onTapContinue(),
                      text: 'Guardar',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
