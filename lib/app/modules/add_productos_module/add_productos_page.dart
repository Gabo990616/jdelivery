import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/theme.dart';
import '../../utils/size_config.dart';
import '../../routes/app_pages.dart';
import '../../widgets/common_widgets.dart';
import 'add_productos_controller.dart';

class AddProductosPage extends GetView<AddProductosController> {
  const AddProductosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) =>
          Get.offAllNamed(Routes.productos),
      child: Scaffold(
        backgroundColor: AppColors.alternativeScaffold,
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () => Get.offAllNamed(Routes.productos),
            child: Icon(Icons.arrow_back, size: 20.h),
          ),
          title: Text(
            controller.isEditing.value
                ? 'Modificar Producto'
                : 'Añadir Producto',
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
                        Icons.kitchen,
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
                                : 'Nuevo producto',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            controller.isEditing.value
                                ? 'Modifica el nombre y precio.'
                                : 'Agrega el nombre y precio.',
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
                      hintText: "Nombre del Producto",
                      validator: controller.functions.nonOptionalNameValidator,
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            controller: controller.costController,
                            prefixIcon: Icon(
                              Icons.receipt_long_rounded,
                              color: AppColors.hintTextLabel,
                            ),
                            keyboardType: TextInputType.number,
                            hintText: "Precio del Producto",
                            validator:
                                controller.functions.nonOptionalNameValidator,
                            // onChanged: (_) => controller.calculatePrice(),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        SizedBox(
                          width: 80.w,
                          child: UnitsDropdown(
                            unitIndex: controller.unitIndex,
                            onChanged: (_) {},
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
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
