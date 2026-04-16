import 'package:get/get.dart';

import '../../utils/utils.dart';
import 'plato_controller.dart';

class PlatoBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PlatoController(functions: Functions()));
  }
}
