import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppLocalization {
  static AppLocalization of(BuildContext context) {
    return Localizations.of(context, AppLocalization);
  }

  static const _strings = <String, String>{
    'login': 'Login',
    'errorWhileLogin': 'Erro ao tentar fazer login',
    'tryAgain': 'Tentar novamente',
  };

  // Se a string para "label" não existir, será exibido "[LABEL]"
  static String _get(String label) =>
      _strings[label] ?? '[${label.toUpperCase()}]';

  String get tryAgain => _get('tryAgain');

  String get login => _get('login');

  String get errorWhileLogin => _get('errorWhileLogin');
}

class ApplocalizationDelegate extends LocalizationsDelegate<AppLocalization> {
  @override
  bool isSupported(Locale locale) => locale.languageCode == 'en';

  @override
  Future<AppLocalization> load(Locale locale) {
    return SynchronousFuture(AppLocalization());
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalization> old) =>
      false;
}
