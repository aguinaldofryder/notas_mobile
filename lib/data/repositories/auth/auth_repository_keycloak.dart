import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:notas/data/repositories/auth/auth_repository.dart';
import 'package:notas/utils/result.dart';

class AuthRepositoryKeyCloak extends AuthRepository {
  final FlutterAppAuth _appAuth = FlutterAppAuth();

  @override
  Future<bool> get isAuthenticated => Future.value(false);

  @override
  Future<Result<void>> login({
    required String email,
    required String password,
  }) async {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<Result<void>> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }
}
