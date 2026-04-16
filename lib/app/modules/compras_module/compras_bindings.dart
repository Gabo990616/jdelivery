import 'package:get/get.dart';

import '../../utils/utils.dart';
import 'compras_controller.dart';

class ComprasBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ComprasController(functions: Functions()));
  }
}
