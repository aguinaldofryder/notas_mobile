import 'package:notas/data/repositories/auth/auth_repository.dart';
import 'package:notas/data/repositories/auth/auth_repository_keycloak.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> get providers {
  return [
    ChangeNotifierProvider(
      create: (context) => AuthRepositoryKeyCloak() as AuthRepository,
    ),
  ];
}
