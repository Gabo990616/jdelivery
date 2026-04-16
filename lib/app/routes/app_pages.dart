import '../../app/modules/compras_module/compras_page.dart';
import '../../app/modules/compras_module/compras_bindings.dart';
import '../../app/modules/add_productos_module/add_productos_page.dart';
import '../../app/modules/add_productos_module/add_productos_bindings.dart';
import '../../app/modules/productos_module/productos_page.dart';
import '../../app/modules/productos_module/productos_bindings.dart';
import '../../app/modules/add_venta_module/add_venta_page.dart';
import '../../app/modules/add_venta_module/add_venta_bindings.dart';
import '../../app/modules/ventas_module/ventas_page.dart';
import '../../app/modules/ventas_module/ventas_bindings.dart';
import '../../app/modules/dashboard_module/dashboard_page.dart';
import '../../app/modules/dashboard_module/dashboard_bindings.dart';
import '../../app/modules/add_plato_module/add_plato_page.dart';
import '../../app/modules/add_plato_module/add_plato_bindings.dart';
import '../../app/modules/plato_module/plato_page.dart';
import '../../app/modules/plato_module/plato_bindings.dart';
import 'package:get/get.dart';

import '../modules/add_compra_module/add_compra_bindings.dart';
import '../modules/add_compra_module/add_compra_page.dart';
part './app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.platos,
      page: () => PlatoPage(),
      binding: PlatoBinding(),
    ),
    GetPage(
      name: Routes.addPlato,
      page: () => AddPlatoPage(),
      binding: AddPlatoBinding(),
    ),
    GetPage(
      name: Routes.dashboard,
      page: () => DashboardPage(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.ventas,
      page: () => VentasPage(),
      binding: VentasBinding(),
    ),
    GetPage(
      name: Routes.addVenta,
      page: () => AddVentaPage(),
      binding: AddVentaBinding(),
    ),
    GetPage(
      name: Routes.productos,
      page: () => ProductosPage(),
      binding: ProductosBinding(),
    ),
    GetPage(
      name: Routes.addProducto,
      page: () => AddProductosPage(),
      binding: AddProductosBinding(),
    ),
    GetPage(
      name: Routes.compras,
      page: () => ComprasPage(),
      binding: ComprasBinding(),
    ),
    GetPage(
      name: Routes.addCompra,
      page: () => AddCompraPage(),
      binding: AddCompraBinding(),
    ),
  ];
}
