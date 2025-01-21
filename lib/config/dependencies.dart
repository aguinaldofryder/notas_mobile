import 'package:notas/data/repositories/auth/auth_repository.dart';
import 'package:notas/data/repositories/auth/auth_repository_keycloak.dart';
import 'package:notas/data/services/shared_preferences_service.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

List<SingleChildWidget> get providers {
  return [
    Provider(create: (context) => SharedPreferencesService()),
    ChangeNotifierProvider(
      create:
          (context) =>
              AuthRepositoryKeyCloak(sharedPreferencesService: context.read())
                  as AuthRepository,
    ),
  ];
}
