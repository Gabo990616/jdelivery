import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../data/repository/repository.dart';
import '../../routes/app_pages.dart';
import '../../utils/utils.dart';

class AddCompraController extends GetxController {
  AddCompraController({required this.functions, required this.dialogs});

  final Functions functions;
  final Dialogs dialogs;
  final productosComprados = <ProductoComprado>[].obs;

  final selectedDate = DateTime.now().obs;
  final dateController = TextEditingController();
  final totalProductos = 0.obs;
  final totalCostes = '0.0'.obs;

  final isEdit = false.obs;
  late final DateTime originalDate;
  final editIndex = 0.obs;

  @override
  void onInit() {
    initProductosComprados();
    super.onInit();
  }

  void initProductosComprados() {
    final args = Get.arguments;
    if (args != null && args is int) {
      isEdit.value = true;
      editIndex.value = args;
      final compras = functions.getCompras();
      final compra = compras.elementAt(editIndex.value);
      originalDate = DateFormat("dd/MM/yyyy").parse(compra.dia);
      selectedDate.value = originalDate;
      dateController.text = compra.dia;
      productosComprados.addAll(compra.productosComprados);
      calculateTotales();
    } else {
      final productos = functions.getProductos();
      productosComprados.addAll(
        productos
            .map(
              (producto) => ProductoComprado(producto: producto, cantidad: 0),
            )
            .toList(),
      );
    }
  }

  void addCantidad(int index) {
    productosComprados[index] = productosComprados[index].copyWith(
      cantidad: productosComprados[index].cantidad + 1,
    );
    calculateTotales();
  }

  void decreaseCantidad(int index) {
    if (productosComprados[index].cantidad == 0) return;
    productosComprados[index] = productosComprados[index].copyWith(
      cantidad: productosComprados[index].cantidad - 1,
    );
    calculateTotales();
  }

  void calculateTotales() {
    totalProductos.value = 0;
    totalCostes.value = '0.0';
    for (final productoVendido in productosComprados) {
      if (productoVendido.cantidad != 0) {
        totalProductos.value++;
      }
      totalCostes.value =
          (double.parse(totalCostes.value) +
                  productoVendido.producto.precio * productoVendido.cantidad)
              .toStringAsFixed(2);
    }
  }

  void onTapSave() {
    double costo = double.parse(totalCostes.value);

    final dia = DateFormat("dd/MM/yyyy").format(selectedDate.value);
    final compraFinal = CompraProducto(
      productosComprados: productosComprados,
      totalCompra: costo,
      dia: dia,
    );
    final existeFecha = functions.getCompras().any(
      (compra) => compra.dia == dia,
    );

    if (costo == 0 || dateController.text.isEmpty) {
      dialogs.showMySnackbar(
        title: 'Error',
        body: 'Revise sus datos',
        type: SnackbarType.error,
      );
    } else if (existeFecha && selectedDate.value != originalDate) {
      dialogs.showYesOrNoDialog(
        title: 'Atención',
        content:
            'Ya existe una compra registrada para esta fecha, desea continuar?',
        onTapYes: () => completarCompra(compra: compraFinal),
        onTapNo: () => Get.back(),
      );
    } else {
      completarCompra(compra: compraFinal);
    }
  }

  void completarCompra({required CompraProducto compra}) {
    final comprasBox = functions.getComprasBox();
    isEdit.value
        ? comprasBox.putAt(editIndex.value, compra)
        : comprasBox.add(compra);
    Get.offAllNamed(Routes.compras);
  }
}
