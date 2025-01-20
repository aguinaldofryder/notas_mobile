/// Classe utilitária para encapsular dados de resultado
///
/// Avalie o resultado usando uma instrução switch:
/// ```dart
/// switch (result) {
///   case Ok(): {
///     print(result.value);
///   }
///   case Error(): {
///     print(result.error);
///   }
/// }
/// ```
sealed class Result<T> {
  const Result();

  /// Cria um [Result] de sucesso, preenchido com o [value] especificado.
  const factory Result.ok(T value) = Ok._;

  /// Cria um [Result] de erro, preenchido com o [error] especificado.
  const factory Result.error(Exception error) = Error._;
}

/// Subclasse de Result para valores
final class Ok<T> extends Result<T> {
  const Ok._(this.value);

  /// Valor retornado no resultado
  final T value;

  @override
  String toString() => 'Result<$T>.ok($value)';
}

/// Subclasse de Result para erros
final class Error<T> extends Result<T> {
  const Error._(this.error);

  /// Erro retornado no resultado
  final Exception error;

  @override
  String toString() => 'Result<$T>.error($error)';
}
