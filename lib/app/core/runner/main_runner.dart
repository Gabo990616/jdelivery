import 'dart:async';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../../data/repository/plato.dart';
import '../../data/repository/productos.dart';
import '../../data/repository/venta.dart';

typedef AppBuilder = Widget Function();

mixin MainRunner {
  static Future<void> run({required AppBuilder appBuilder}) async {
    WidgetsFlutterBinding.ensureInitialized();

    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      developer.log(
        details.exceptionAsString(),
        name: 'FlutterError',
        stackTrace: details.stack,
      );
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      developer.log(
        error.toString(),
        name: 'PlatformDispatcher',
        stackTrace: stack,
      );
      return false;
    };

    try {
      if (kDebugMode) {
        debugPrint = (String? message, {int? wrapWidth}) {
          developer.log(message ?? '', name: 'JDeliveryApp');
        };
      }

      await Future.wait([
        initializeDateFormatting('en_US', null),
        Hive.initFlutter(),
      ]);

      Intl.defaultLocale = 'en_US';

      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(PlatoImplAdapter());
      }
      if (!Hive.isAdapterRegistered(1)) {
        Hive.registerAdapter(VentaImplAdapter());
      }
      if (!Hive.isAdapterRegistered(2)) {
        Hive.registerAdapter(PlatosVendidosImplAdapter());
      }
      if (!Hive.isAdapterRegistered(3)) {
        Hive.registerAdapter(ProductoImplAdapter());
      }
      if (!Hive.isAdapterRegistered(4)) {
        Hive.registerAdapter(CompraProductoImplAdapter());
      }
      if (!Hive.isAdapterRegistered(5)) {
        Hive.registerAdapter(ProductoCompradoImplAdapter());
      }

      await Future.wait([
        Hive.openBox('settings'),
        Hive.openBox<Plato>('platos'),
        Hive.openBox<Venta>('ventas'),
        Hive.openBox<Producto>('productos'),
        Hive.openBox<CompraProducto>('compras'),
      ]);

      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      runApp(appBuilder());
    } catch (e, st) {
      developer.log('Startup failure: $e', name: 'Startup', stackTrace: st);
      rethrow;
    }
  }
}
