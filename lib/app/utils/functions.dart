import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../data/repository/repository.dart';

class Functions {
  Functions();

  Box<Plato> getPlatosBox() {
    return Hive.box<Plato>('platos');
  }

  List<Plato> getPlatos() {
    final platosBox = Hive.box<Plato>('platos');
    final platos = platosBox.values.toList();
    return platos;
  }

  Box<Venta> getVentasBox() {
    return Hive.box<Venta>('ventas');
  }

  List<Venta> getVentas() {
    final ventasBox = Hive.box<Venta>('ventas');
    final ventas = ventasBox.values.toList();
    return ventas;
  }

  Box<CompraProducto> getComprasBox() {
    return Hive.box<CompraProducto>('compras');
  }

  List<CompraProducto> getCompras() {
    final comprasBox = Hive.box<CompraProducto>('compras');
    final compras = comprasBox.values.toList();
    return compras;
  }

  Box<Producto> getProductosBox() {
    return Hive.box<Producto>('productos');
  }

  List<Producto> getProductos() {
    final productosBox = Hive.box<Producto>('productos');
    final productos = productosBox.values.toList();
    return productos;
  }

  String moneyFormatter(double value) {
    final formatter = NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$',
      decimalDigits: 2,
    );
    return formatter.format(value);
  }

  Widget? getMaxCharsWidget(
    BuildContext context, {
    int? currentLength,
    int? maxLength,
    bool? isFocused,
  }) => currentLength == maxLength ? Text("Max. $maxLength chars") : null;

  String getDiaSemana(DateTime date) {
    switch (date.weekday) {
      case DateTime.monday:
        return 'L';
      case DateTime.tuesday:
        return 'M';
      case DateTime.wednesday:
        return 'X';
      case DateTime.thursday:
        return 'J';
      case DateTime.friday:
        return 'V';
      case DateTime.saturday:
        return 'S';
      case DateTime.sunday:
        return 'D';
      default:
        return '';
    }
  }

  String? nonOptionalNameValidator(String? text) {
    if (text == null || text.isEmpty) {
      return 'Este Campo es requerido';
    }
    return null;
  }
}
