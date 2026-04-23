import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jdelivery/app/utils/size_config.dart';

import '../../../generated/assets.dart';
import '../../core/theme/theme.dart';
import '../../routes/routes.dart';
import '../../widgets/common_widgets.dart';
import 'dashboard_controller.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.alternativeScaffold,
        appBar: AppBar(
          title: ListTile(
            title: Text(
              '¡Bienvenido!',
              style: AppTextStyles.base.headline200.heavy,
            ),
            subtitle: Text('Aquí podrás ver tus estadísticas'),
            trailing: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(color: AppColors.warning500),
              ),
              child: Image.asset(Assets.iconsEmblema),
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 12.h, left: 16.w, right: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.w),
              Text(
                'Estadísticas de la semana',
                style: AppTextStyles.base.headline300.heavy,
              ),
              Obx(() {
                return Column(
                  children: [
                    Row(
                      children: [
                        StaticsWidget(
                          title: 'Ventas',
                          value: controller.functions.moneyFormatter(
                            controller.totalVentasSemana.value,
                          ),
                          icon: Icons.attach_money,
                          iconColor: AppColors.success700,
                        ),
                        SizedBox(width: 12.w),
                        StaticsWidget(
                          title: 'Costes',
                          value: controller.functions.moneyFormatter(
                            controller.costesSemana.value,
                          ),
                          icon: Icons.shopping_cart_outlined,
                          iconColor: AppColors.errorNotFound,
                        ),
                        SizedBox(width: 12.w),
                        StaticsWidget(
                          title: 'Utilidad',
                          value: controller.functions.moneyFormatter(
                            controller.utilidadSemana.value,
                          ),
                          icon: Icons.stacked_line_chart,
                          iconColor: AppColors.primary700.withRed(150),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        StaticsWidget(
                          title: 'Platos',
                          value: controller.platosSemana.value.toString(),
                          icon: Icons.restaurant,
                          iconColor: AppColors.primary700,
                        ),
                        SizedBox(width: 12.w),
                        StaticsWidget(
                          title: 'Compras',
                          value: controller.functions.moneyFormatter(
                            controller.totalComprasSemana.value,
                          ),
                          icon: Icons.shopping_basket,
                          iconColor: AppColors.danger700,
                        ),
                      ],
                    ),
                  ],
                );
              }),
              SizedBox(height: 24.w),
              Row(
                children: [
                  Text(
                    'Resumen de ventas',
                    style: AppTextStyles.base.label100.heavy,
                  ),
                  Text(
                    ' (últimos 7 días)',
                    style: AppTextStyles.base.label100.light,
                  ),
                ],
              ),
              LineChartSample2(dayValues: controller.dayValues),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SectionSelectorWidget(
                    gradientColors: [
                      AppColors.primary500.withRed(100),
                      AppColors.primary800.withRed(100),
                    ],
                    iconColor: AppColors.primary800.withRed(100),
                    icon: Icons.restaurant_menu_rounded,
                    title: 'Ver Platos',
                    subTitle: 'Gestiona tus platos',
                    onTap: () => Get.toNamed(Routes.platos),
                  ),
                  SectionSelectorWidget(
                    gradientColors: [AppColors.success500, AppColors.success700],
                    iconColor: AppColors.success700,
                    icon: Icons.analytics,
                    title: 'Ver Ventas',
                    subTitle: 'Gestiona tus ventas',
                    onTap: () => Get.toNamed(Routes.ventas),
                  ),
                ],
              ),
              SizedBox(height: 12.w),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SectionSelectorWidget(
                    gradientColors: [AppColors.warning500, AppColors.warning800],
                    iconColor: AppColors.warning800,
                    icon: Icons.kitchen,
                    title: 'Ver Productos',
                    subTitle: 'Gestiona tus productos',
                    onTap: () => Get.toNamed(Routes.productos),
                  ),
                  SectionSelectorWidget(
                    gradientColors: [AppColors.danger500, AppColors.danger700],
                    iconColor: AppColors.danger700,
                    icon: Icons.shopping_basket,
                    title: 'Ver Compras',
                    subTitle: 'Gestiona tus compras',
                    onTap: () => Get.toNamed(Routes.compras),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
