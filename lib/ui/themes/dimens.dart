import 'package:flutter/material.dart';

abstract final class Dimens {
  const Dimens();

  /// Padding horizontal geral usado para separar os itens da UI
  static const paddingHorizontal = 20.0;

  /// Padding vertical geral usado para separar os itens da UI
  static const paddingVertical = 24.0;

  /// Padding horizontal para as bordas da tela
  double get paddingScreenHorizontal;

  /// Padding vertical para as bordas da tela.
  double get paddingScreenVertical;

  double get profilePictureSize;

  /// Padding horizontal simétrico para as bordas da tela
  EdgeInsets get edgeInsetsScreenHorizontal =>
      EdgeInsets.symmetric(horizontal: paddingScreenHorizontal);

  /// Padding vertical simétrico para as bordas da tela
  EdgeInsets get edgeInsetsScreenSymmetric => EdgeInsets.symmetric(
    horizontal: paddingScreenHorizontal,
    vertical: paddingScreenVertical,
  );

  static const Dimens desktop = _DimensDesktop();
  static const Dimens mobile = _DimensMobile();

  /// Obtem a definição de dimensões com base no tamanho da tela
  factory Dimens.of(BuildContext context) => switch (MediaQuery.sizeOf(
    context,
  ).width) {
    > 600 => desktop,
    _ => mobile,
  };
}

/// Dimensões mobile (para dispositivos móveis)
final class _DimensMobile extends Dimens {
  @override
  final double paddingScreenHorizontal = Dimens.paddingHorizontal;

  @override
  final double paddingScreenVertical = Dimens.paddingVertical;

  @override
  final double profilePictureSize = 64.0;

  const _DimensMobile();
}

/// Dimensões para desktop/web
final class _DimensDesktop extends Dimens {
  @override
  final double paddingScreenHorizontal = 100.0;

  @override
  final double paddingScreenVertical = 64.0;

  @override
  final double profilePictureSize = 128.0;

  const _DimensDesktop();
}
