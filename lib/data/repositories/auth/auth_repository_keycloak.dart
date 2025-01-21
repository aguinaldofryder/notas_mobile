import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:logging/logging.dart';
import 'package:notas/config/appconfig.dart';
import 'package:notas/data/repositories/auth/auth_repository.dart';
import 'package:notas/data/services/shared_preferences_service.dart';
import 'package:notas/utils/result.dart';

class AuthRepositoryKeyCloak extends AuthRepository {
  static const _tokenKey = 'TOKEN';

  AuthRepositoryKeyCloak({
    required SharedPreferencesService sharedPreferencesService,
  }) : _sharedPreferencesService = sharedPreferencesService;

  final SharedPreferencesService _sharedPreferencesService;

  final FlutterAppAuth _appAuth = FlutterAppAuth();

  final _log = Logger('AuthRepositoryKeyCloak');

  bool? _isAuthenticated;
  String? _authToken;

  @override
  Future<bool> get isAuthenticated async {
    if (_isAuthenticated == null) {
      await _fetch();
    }

    return _isAuthenticated ?? false;
  }

  Future<void> _fetch() async {
    final result = await _sharedPreferencesService.getString(_tokenKey);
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
  Future<Result<void>> login() async {
    try {
      final AuthorizationTokenResponse result = await _appAuth
          .authorizeAndExchangeCode(
            AuthorizationTokenRequest(
              AppConfig.keycloakClientId,
              AppConfig.keycloakRedirectUri,
              issuer: AppConfig.keycloakIssuer,
            ),
          );

      if (result.accessToken == null) {
        _log.info('No access token');
        return Result.error(Exception('No access token'));
      }

      _log.info('User logged int');
      _isAuthenticated = true;
      _authToken = result.accessToken;

      return await _sharedPreferencesService.setString(_tokenKey, _authToken!);
    } on Exception catch (e) {
      _log.warning('Error logging in: $e');
      return Result.error(e);
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      _isAuthenticated = false;
      _authToken = null;
      return _sharedPreferencesService.remove(_tokenKey);
    } on Exception catch (e) {
      _log.warning('Error logging out: $e');
      return Result.error(e);
    }
  }
}
