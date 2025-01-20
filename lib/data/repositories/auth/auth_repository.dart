import 'package:flutter/foundation.dart';
import 'package:notas/utils/result.dart';

abstract class AuthRepository extends ChangeNotifier {
  /// Retorna true quando o usuário está autenticado.
  /// Retorna [Future] porque será carregado um estado salvo na memória na primeira vez.
  Future<bool> get isAuthenticated;

  /// Realiza login
  Future<Result<void>> login({required String email, required String password});

  /// Realiza logout
  Future<Result<void>> logout();
}
