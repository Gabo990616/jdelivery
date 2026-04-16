import 'package:get/get.dart';
import '../../utils/utils.dart';
import 'add_plato_controller.dart';

class AddPlatoBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddPlatoController(functions: Functions()));
  }
}
