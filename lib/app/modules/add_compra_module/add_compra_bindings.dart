import 'package:get/get.dart';

import '../../utils/utils.dart';
import 'add_compra_controller.dart';

class AddCompraBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => AddCompraController(functions: Functions(), dialogs: Dialogs()),
    );
  }
}
