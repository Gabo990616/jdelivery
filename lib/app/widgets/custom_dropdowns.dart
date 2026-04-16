import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/theme/theme.dart';
import '../modules/add_productos_module/add_productos_controller.dart';
import '../utils/utils.dart';

class UnitsDropdown extends GetView<AddProductosController> {
  const UnitsDropdown({
    super.key,
    required this.unitIndex,
    required this.onChanged,
    this.unitId,
  });

  final RxInt unitIndex;
  final void Function(EnumUnits?) onChanged;
  final String? unitId;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: const BorderSide(
              width: 1,
              style: BorderStyle.solid,
              color: AppColors.lineBorderLight,
            ),
            borderRadius: BorderRadius.all(Radius.circular(12.r)),
          ),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<EnumUnits>(
            isExpanded: true,
            value: EnumUnits.values[unitIndex.value],
            items: EnumUnits.values.map((unit) {
              return DropdownMenuItem(
                value: unit,
                child: Row(
                  children: [
                    // SvgPicture.asset(country.flag),
                    // SizedBox(width: 8.w),
                    Text(unit.name, style: AppTextStyles.base),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              unitIndex(EnumUnits.values.indexOf(value ?? EnumUnits.lb));
              onChanged(value);
            },
          ),
        ),
      );
    });
  }
}
