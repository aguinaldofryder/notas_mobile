import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class NumericInputFormatter extends TextInputFormatter {
  final NumberFormat formatter;

  NumericInputFormatter({required this.formatter});

  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.selection.baseOffset == 0) {
      print(true);
      return newValue;
    }

    double value = double.parse(newValue.text);

    String newText = formatter.format(value / 100);

    return newValue.copyWith(
      text: newText,
      selection: new TextSelection.collapsed(offset: newText.length),
    );
  }
}
