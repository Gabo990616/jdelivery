import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../data/repository/repository.dart';
import '../../routes/routes.dart';
import '../../utils/functions.dart';

class AddPlatoController extends GetxController {
  AddPlatoController({required this.functions});

  final Functions functions;
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final costController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final salary = '0.0'.obs;
  final utility = '0.0'.obs;
  late final int? platoEditIndex;
  final isEditing = false.obs;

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
      final newPlato = Plato(
        name: nameController.text,
        price: double.parse(priceController.text),
        cost: double.parse(costController.text),
      );
      final platosBox = Hive.box<Plato>('platos');
      isEditing.value
          ? platosBox.putAt(platoEditIndex!, newPlato)
          : platosBox.add(newPlato);
      Get.offAllNamed(Routes.platos);
    }
  }

  void calculatePrice() {
    final cost = double.parse(
      costController.text.isEmpty ? '0' : costController.text,
    );
    priceController.text = (cost * 2.2).toStringAsFixed(2);
    calculateUtility();
  }

  void calculateUtility() {
    final price = double.parse(
      priceController.text.isEmpty ? '0' : priceController.text,
    );
    utility((price * 0.3).toStringAsFixed(2));
    salary((price * 0.1).toStringAsFixed(2));
  }

  void isForEdit() {
    final args = Get.arguments;
    if (args != null) {
      isEditing.value = true;
      platoEditIndex = args;
      final plato = functions.getPlatos().elementAt(platoEditIndex!);
      nameController.text = plato.name;
      priceController.text = plato.price.toString();
      costController.text = plato.cost.toString();
      calculatePrice();
      calculateUtility();
    }
  }
}
