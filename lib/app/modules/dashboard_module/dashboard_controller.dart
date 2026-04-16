import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../data/repository/repository.dart';
import '../../utils/utils.dart';

class DashboardController extends GetxController {
  DashboardController({required this.functions});

  final Functions functions;
  final String title = 'Dashboard Page';

  final totalVentasSemana = 0.0.obs;
  final costesSemana = 0.0.obs;
  final utilidadSemana = 0.0.obs;
  final platosSemana = 0.obs;
  final totalComprasSemana = 0.0.obs;
  late List<Venta> ventas;
  late List<CompraProducto> compras;
  final dayValues = <DayValue>[].obs;
  final charLeftValues = <int>[].obs;

  @override
  void onInit() {
    ventas = functions.getVentas();
    compras = functions.getCompras();
    calcularSemana();
    calcularChart();
    super.onInit();
  }

  void calcularSemana() {
    final now = DateTime.now();
    final sundayOfCurrentWeek = now.add(Duration(days: -now.weekday));

    final format = DateFormat("dd/MM/yyyy");
    final ventasSemana = ventas.where((venta) {
      final ventaDate = format.parse(venta.dia);
      return ventaDate.compareTo(sundayOfCurrentWeek) >= 0;
    }).toList();
    final comprasSemana = compras.where((compra) {
      final compraDate = format.parse(compra.dia);
      return compraDate.compareTo(sundayOfCurrentWeek) >= 0;
    }).toList();

    for (final venta in ventasSemana) {
      totalVentasSemana.value = totalVentasSemana.value + venta.venta;
      costesSemana.value = costesSemana.value + venta.costo;
      for (final platoVendido in venta.platosVendidos) {
        platosSemana.value = platosSemana.value + platoVendido.cantidad;
      }
      utilidadSemana.value = utilidadSemana.value + venta.utilidad;
    }
    for (final compra in comprasSemana) {
      totalComprasSemana.value = totalComprasSemana.value + compra.totalCompra;
    }
  }

  void calcularChart() {
    dayValues.value = <DayValue>[];
    final now = DateTime.now();
    final sevenDaysAgo = now.add(Duration(days: -7));
    final maxVenta = 0.0.obs;
    final format = DateFormat("dd/MM/yyyy");

    final ventasDaysAgo = ventas.where((venta) {
      final ventaDate = format.parse(venta.dia);
      return ventaDate.compareTo(sevenDaysAgo) >= 0;
    }).toList();

    final ventasOrderedByDate = ventasDaysAgo.toList()
      ..sort((a, b) => a.dia.compareTo(b.dia));

    for (final venta in ventasOrderedByDate) {
      if (venta.venta > maxVenta.value) {
        maxVenta.value = venta.venta;
      }
      final date = format.parse(venta.dia);
      final dayOfWeek = functions.getDiaSemana(date);
      dayValues.add(DayValue(day: dayOfWeek, value: venta.venta));
    }

    debugPrint('${ventasDaysAgo.length}');
  }
}
