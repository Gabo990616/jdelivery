import 'package:get/get.dart';

import '../../utils/utils.dart';
import 'add_productos_controller.dart';

class AddProductosBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddProductosController(functions: Functions()));
  }
}
