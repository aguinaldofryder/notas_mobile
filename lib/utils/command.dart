import 'package:flutter/material.dart';
import 'package:notas/utils/result.dart';

typedef CommandAction0<T> = Future<Result<T>> Function();
typedef CommandAction1<T, A> = Future<Result<T>> Function(A);

/// Facilita a interação com um ViewModel.
///
/// Encapsula uma ação,
/// expõe seus estados de execução e erro,
/// e garante que ela não possa ser iniciada novamente até que seja concluída.
///
/// Use [Command0] para ações sem argumentos.
/// Use [Command0] para ações com um argumento.
///
/// As ações devem retornar um [Result].
///
/// Consome o resultado da ação ouvindo as mudanças e,
/// em seguida, chama [clearResult] quando o estado for consumido.
abstract class Command<T> extends ChangeNotifier {
  Command();

  bool _running = false;

  /// True quando a ação está em execução.
  bool get running => _running;

  Result<T>? _result;

  /// True se a ação foi concluída com erro.
  bool get error => _result is Error;

  /// True se a ação foi concluída com sucesso.
  bool get completed => _result is Ok;

  /// Obtem o último resultado da ação.
  Result<T>? get result => _result;

  /// Limpar o último resultado da ação.
  void clearResult() {
    _result = null;
    notifyListeners();
  }

  /// Implementação interna de execução.
  Future<void> _execute(CommandAction0<T> action) async {
    // Garanta que a ação não possa ser iniciada múltiplas vezes.
    // ex. evitar múltiplos toques no botão.
    if (_running) return;

    // Notifica os listeners.
    // ex. o botão exibe o estado de carregamento.
    _running = true;
    _result = null;
    notifyListeners();

    try {
      _result = await action();
    } finally {
      _running = false;
      notifyListeners();
    }
  }
}

/// [Command] sem argumentos.
/// Recebe um [CommandAction0] como ação.
class Command0<T> extends Command<T> {
  Command0(this._action);

  final CommandAction0<T> _action;

  /// Executa a ação.
  Future<void> execute() async {
    await _execute(_action);
  }
}

/// [Command] com um argumento.
/// Recebe um [CommandAction1] como ação.
class Command1<T, A> extends Command<T> {
  Command1(this._action);

  final CommandAction1<T, A> _action;

  /// Executa a ação com o argumento especificado.
  Future<void> execute(A argument) async {
    await _execute(() => _action(argument));
  }
}
