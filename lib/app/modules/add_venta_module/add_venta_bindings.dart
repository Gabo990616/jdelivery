import 'package:get/get.dart';

import '../../utils/utils.dart';
import 'add_venta_controller.dart';

class AddVentaBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => AddVentaController(functions: Functions(), dialogs: Dialogs()),
    );
  }
}
