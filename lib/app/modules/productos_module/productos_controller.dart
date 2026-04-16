import 'package:get/get.dart';

import '../../utils/functions.dart';

class ProductosController extends GetxController {
  ProductosController({required this.functions});

  Functions functions;

  final products = [].obs;

  @override
  void onInit() {
    getProducts();
    super.onInit();
  }

  void getProducts() {
    products(functions.getProductos());
  }

  void removeProduct({required int id}) {
    functions.getProductosBox().deleteAt(id);
    getProducts();
  }
}
