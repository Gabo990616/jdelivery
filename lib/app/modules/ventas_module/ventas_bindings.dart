import 'package:get/get.dart';

import '../../utils/utils.dart';
import 'ventas_controller.dart';

class VentasBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VentasController(functions: Functions()));
  }
}
