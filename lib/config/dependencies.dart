import 'package:dio/dio.dart';
import 'package:notas/data/repositories/auth/auth_repository.dart';
import 'package:notas/data/repositories/auth/keycloak_auth_repository.dart';
import 'package:notas/data/repositories/invoices/http_invoice_repository.dart';
import 'package:notas/data/repositories/invoices/invoice_repository.dart';
import 'package:notas/data/services/shared_preferences_service.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> get providers {
  return [
    Provider(create: (context) => SharedPreferencesService()),
    Provider(create: (context) => Dio()),
    Provider(create: (context) => HttpInvoiceRepository(dio: context.read())),
    ChangeNotifierProvider(
      create:
          (context) =>
              KeycloakAuthRepository(sharedPreferencesService: context.read())
                  as AuthRepository,
    ),
    ChangeNotifierProvider(
      create:
          (context) =>
              HttpInvoiceRepository(dio: context.read()) as InvoiceRepository,
    ),
  ];
}
