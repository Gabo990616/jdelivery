import 'package:get/get.dart';

import '../../utils/utils.dart';
import 'dashboard_controller.dart';


class DashboardBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DashboardController(functions: Functions()));
  }
}
