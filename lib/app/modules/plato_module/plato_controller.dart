import 'package:get/get.dart';

import '../../utils/utils.dart';

class PlatoController extends GetxController {
  PlatoController({required this.functions});

  Functions functions;

  final platos = [].obs;

  @override
  void onInit() {
    getPlatos();
    super.onInit();
  }

  void getPlatos() {
    platos(functions.getPlatos());
  }

  void removePlato({required int id}) {
    functions.getPlatosBox().deleteAt(id);
    getPlatos();
  }
}
