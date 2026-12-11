import 'dart:math';

import 'package:flutter/services.dart';

/// Formata um CPF como NNN.NNN.NNN-NN enquanto é digitado.
class CpfInputFormatter extends TextInputFormatter {
  static const _maxDigits = 11;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final formatted = formatCPF(newValue.text);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String formatCPF(String cpf) {
    var digits = cpf.replaceAll(RegExp(r'\D'), '');
    digits = digits.substring(0, min(digits.length, _maxDigits));

    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i == 3 || i == 6) buffer.write('.');
      if (i == 9) buffer.write('-');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }
}
