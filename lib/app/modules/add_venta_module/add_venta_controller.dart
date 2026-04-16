import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../data/repository/repository.dart';
import '../../routes/routes.dart';
import '../../utils/utils.dart';

class AddVentaController extends GetxController {
  AddVentaController({required this.functions, required this.dialogs});
  final Functions functions;
  final Dialogs dialogs;
  final platosVendidos = <PlatosVendidos>[].obs;

  final selectedDate = DateTime.now().obs;
  final dateController = TextEditingController();
  final totalPlatos = 0.obs;
  final totalIngresos = '0.0'.obs;
  final totalCostes = '0.0'.obs;
  final utility = '0.0'.obs;

  final isEdit = false.obs;
  late final DateTime originalDate;
  final editIndex = 0.obs;

  @override
  void onInit() {
    initPlatosVendidos();
    super.onInit();
  }

  void initPlatosVendidos() {
    final args = Get.arguments;
    if (args != null && args is int) {
      isEdit.value = true;
      editIndex.value = args;
      final ventas = functions.getVentas();
      final venta = ventas.elementAt(editIndex.value);
      originalDate = DateFormat("dd/MM/yyyy").parse(venta.dia);
      selectedDate.value = originalDate;
      dateController.text = venta.dia;
      platosVendidos.addAll(venta.platosVendidos);
      calculateTotales();
    } else {
      final platos = functions.getPlatos();
      platosVendidos.addAll(
        platos
            .map((plato) => PlatosVendidos(plato: plato, cantidad: 0))
            .toList(),
      );
    }
  }

  void addCantidad(int index) {
    platosVendidos[index] = platosVendidos[index].copyWith(
      cantidad: platosVendidos[index].cantidad + 1,
    );
    calculateTotales();
  }

  void decreaseCantidad(int index) {
    if (platosVendidos[index].cantidad == 0) return;
    platosVendidos[index] = platosVendidos[index].copyWith(
      cantidad: platosVendidos[index].cantidad - 1,
    );
    calculateTotales();
  }

  void calculateTotales() {
    totalPlatos.value = 0;
    totalIngresos.value = '0.0';
    totalCostes.value = '0.0';
    utility.value = '0.0';
    for (final platoVendido in platosVendidos) {
      totalPlatos.value += platoVendido.cantidad;
      totalIngresos.value =
          (double.parse(totalIngresos.value) +
                  platoVendido.plato.price * platoVendido.cantidad)
              .toStringAsFixed(2);
      totalCostes.value =
          (double.parse(totalCostes.value) +
                  platoVendido.plato.cost * platoVendido.cantidad)
              .toStringAsFixed(2);
    }
    utility.value = (double.parse(totalIngresos.value) * 0.3).toStringAsFixed(
      2,
    );
  }

  void onTapSave() {
    double venta = double.parse(totalIngresos.value);
    double costo = double.parse(totalCostes.value);

    final utilidad = venta * 0.3;
    final salario = venta * 0.1;
    final otros = venta * 0.1;
    final dia = DateFormat("dd/MM/yyyy").format(selectedDate.value);
    final ventaFinal = Venta(
      platosVendidos: platosVendidos,
      salario: salario,
      utilidad: utilidad,
      costo: costo,
      venta: venta,
      dia: dia,
      otros: otros,
    );
    final existeFecha = functions.getVentas().any((venta) => venta.dia == dia);

    if (venta == 0 || dateController.text.isEmpty) {
      dialogs.showMySnackbar(
        title: 'Error',
        body: 'Revise sus datos',
        type: SnackbarType.error,
      );
    } else if (existeFecha && selectedDate.value != originalDate) {
      dialogs.showYesOrNoDialog(
        title: 'Atención',
        content:
            'Ya existe una venta registrada para esta fecha, desea continuar?',
        onTapYes: () => completarVenta(venta: ventaFinal),
        onTapNo: () => Get.back(),
      );
    } else {
      completarVenta(venta: ventaFinal);
    }
  }

  void completarVenta({required Venta venta}) {
    final ventasBox = functions.getVentasBox();
    isEdit.value
        ? ventasBox.putAt(editIndex.value, venta)
        : ventasBox.add(venta);
    Get.offAllNamed(Routes.ventas);
  }
}
