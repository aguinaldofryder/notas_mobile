import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:notas/data/repositories/auth/auth_repository.dart';
import 'package:notas/utils/command.dart';
import 'package:notas/utils/nil.dart';
import 'package:notas/utils/result.dart';

class LoginViewModel extends ChangeNotifier {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool remember = false;

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  changeRememberMe() {
    remember = !remember;
  }

  LoginViewModel({required AuthRepository authRepository})
      : _authRepository = authRepository {
    login = Command0(_login);
  }

  final AuthRepository _authRepository;
  final _log = Logger('LoginViewModel');

  late Command0<void> login;

  Future<Result<void>> _login() async {
    String username = usernameController.text;
    String password = passwordController.text;

    final result = await _authRepository.login(username, password);
    
    return result;
  }
}
