import 'package:logging/logging.dart';
import 'package:notas/data/repositories/auth/auth_repository.dart';
import 'package:notas/utils/command.dart';
import 'package:notas/utils/result.dart';

class LoginViewModel {
  LoginViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository {
    login = Command0(_login);
  }

  final AuthRepository _authRepository;
  final _log = Logger('LoginViewModel');

  late Command0<void> login;

  Future<Result<void>> _login() async {
    final result = await _authRepository.login();

    if (result is Error<void>) {
      _log.warning('Login failed! ${result.error}');
    }

    return result;
  }
}
