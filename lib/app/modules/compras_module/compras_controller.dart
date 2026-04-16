import 'package:get/get.dart';

import '../../data/repository/repository.dart';
import '../../utils/functions.dart';

class ComprasController extends GetxController {
  ComprasController({required this.functions});

  final Functions functions;
  final showCompra = <bool>[].obs;
  final compras = <CompraProducto>[].obs;

  @override
  void onInit() {
    getCompras();
    updateShowCompras();
    super.onInit();
  }

  void getCompras() {
    final comprasBox = functions.getComprasBox();
    final comprasUnordered = comprasBox.values.toList();
    final comprasOrderedByDate = comprasUnordered.toList()
      ..sort((a, b) => b.dia.compareTo(a.dia));
    compras.value = comprasOrderedByDate;
  }

  void onTapCompra(int index) {
    showCompra[index] = !showCompra[index];
  }

  void removeCompra({required int id}) {
    final comprasBox = functions.getComprasBox();
    final compra = compras[id];
    final index = comprasBox.values.toList().indexOf(compra);
    comprasBox.deleteAt(index);
    getCompras();
  }

  void updateShowCompras() {
    for (int i = 0; i < compras.length; i++) {
      showCompra.add(false);
    }
  }
}
