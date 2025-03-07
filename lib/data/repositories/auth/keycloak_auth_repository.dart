import 'package:dio/dio.dart';
import 'package:logging/logging.dart';
import 'package:notas/data/repositories/auth/auth_repository.dart';
import 'package:notas/data/repositories/auth/keycloak_config.dart';
import 'package:notas/data/services/shared_preferences_service.dart';
import 'package:notas/utils/nil.dart';
import 'package:notas/utils/result.dart';
import 'package:shared_preferences/shared_preferences.dart';

class KeycloakAuthRepository extends AuthRepository {
  //TODO: Alterar para inversão de controle
  final Dio _dio = Dio();
  final SharedPreferencesService _sharedPreferencesService;

  bool? _isAuthenticated;
  String? _authToken;

  final _log = Logger('KeycloakAuthRepository');

  KeycloakAuthRepository(
      {required SharedPreferencesService sharedPreferencesService})
      : _sharedPreferencesService = sharedPreferencesService;

  @override
  Future<Result<void>> login(String username, String password) async {
    try {
      final response = await _dio.post(TOKEN_URL,
          options: Options(contentType: Headers.formUrlEncodedContentType),
          data: {
            'client_id': CLIENT_ID,
            'grant_type': GRANT_TYPE,
            'username': username,
            'password': password
          });

      if (response.statusCode == 200) {
        final data = response.data;
        final accessToken = data['access_token'];
        final refreshToken = data['refresh_token'];

        _isAuthenticated = true;
        _authToken = accessToken;

        // Save token in local storage
        await _sharedPreferencesService.setString("access_token", accessToken);
        await _sharedPreferencesService.setString("refresh_token", refreshToken);

        return Result.ok(nil);
      } else {
        //TODO: Implementar tratamento de erro e mostrar modal
        print("Falha ao fazer o login");
        return Result.error(Exception('Falha ao fazer o login'));
      }
    } catch (e) {
      print(e);
      return Result.error(Exception('Falha ao fazer o login'));
    }
  }

  @override
  Future<bool> get isAuthenticated async {
    if (_isAuthenticated == null) {
      await _fetch();
    }

    return _isAuthenticated ?? false;
  }

  Future<void> _fetch() async {
    final result = await _sharedPreferencesService.getString('access_token');
    switch (result) {
      case Ok<String?>():
        {
          _authToken = result.value;
          _isAuthenticated = result.value != null;
        }
      case Error<String?>():
        {
          _log.severe(
            'Failed to fech Token from SharedPreferences',
            result.error,
          );
        }
    }
  }

  @override
  Future<Result<void>> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }
}
