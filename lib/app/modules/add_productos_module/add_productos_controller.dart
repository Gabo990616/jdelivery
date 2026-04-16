import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../data/repository/repository.dart';
import '../../routes/app_pages.dart';
import '../../utils/utils.dart';

class AddProductosController extends GetxController {
  AddProductosController({required this.functions});

  final Functions functions;
  final nameController = TextEditingController();
  final costController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  late final int? productEditIndex;
  final isEditing = false.obs;
  final unitIndex = 0.obs;

  @override
  void onInit() {
    isForEdit();
    super.onInit();
  }

  bool verifyForm() {
    return formKey.currentState!.validate();
  }

  void onTapContinue() {
    if (verifyForm()) {
      nameController.text = nameController.text.capitalize!;
      final cost = double.parse(costController.text);
      final unit = EnumUnits.values[unitIndex.value].name;
      final newProducto = Producto(
        name: nameController.text,
        precio: cost,
        unidad: unit,
      );
      final productosBox = Hive.box<Producto>('productos');
      isEditing.value
          ? productosBox.putAt(productEditIndex!, newProducto)
          : productosBox.add(newProducto);
      Get.offAllNamed(Routes.productos);
    }
  }

  void isForEdit() {
    final args = Get.arguments;
    if (args != null) {
      isEditing.value = true;
      productEditIndex = args;
      final producto = functions.getProductos().elementAt(productEditIndex!);
      nameController.text = producto.name;
      costController.text = producto.precio.toString();
      unitIndex.value = EnumUnits.values
          .firstWhere((element) => element.name == producto.unidad)
          .index;
    }
  }
}
