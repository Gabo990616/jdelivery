import 'package:get/get.dart';

import '../../data/repository/repository.dart';
import '../../utils/utils.dart';

class VentasController extends GetxController {
  VentasController({required this.functions});

  final Functions functions;
  final showVenta = <bool>[].obs;
  final ventas = <Venta>[].obs;

  @override
  void onInit() {
    getVentas();
    updateShowVentas();
    super.onInit();
  }

  void getVentas() {
    final ventasBox = functions.getVentasBox();
    final ventasUnordered = ventasBox.values.toList();
    final ventasOrderedByDate = ventasUnordered.toList()
      ..sort((a, b) => b.dia.compareTo(a.dia));
    ventas.value = ventasOrderedByDate;
  }

  void onTapVenta(int index) {
    showVenta[index] = !showVenta[index];
  }

  void removeVenta({required int id}) {
    final ventasBox = functions.getVentasBox();
    final venta = ventas[id];
    final index = ventasBox.values.toList().indexOf(venta);
    ventasBox.deleteAt(index);
    getVentas();
  }

  void updateShowVentas() {
    for (int i = 0; i < ventas.length; i++) {
      showVenta.add(false);
    }
  }
}
