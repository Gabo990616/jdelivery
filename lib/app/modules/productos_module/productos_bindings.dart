import 'package:get/get.dart';

import '../../utils/utils.dart';
import 'productos_controller.dart';

class ProductosBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProductosController(functions: Functions()));
  }
}
