import 'dart:math';

import 'package:flutter/services.dart';

/// Formata um telefone brasileiro como (DD) NNNNN-NNNN enquanto é digitado.
class PhoneNumberInputFormatter extends TextInputFormatter {
  static const _maxDigits = 11;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final formatted = formatNumber(newValue.text);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String formatNumber(String number) {
    var digits = number.replaceAll(RegExp(r'\D'), '');
    digits = digits.substring(0, min(digits.length, _maxDigits));

    if (digits.isEmpty) return '';
    if (digits.length <= 2) return '($digits';
    if (digits.length <= 7) {
      return '(${digits.substring(0, 2)}) ${digits.substring(2)}';
    }
    return '(${digits.substring(0, 2)}) ${digits.substring(2, 7)}'
        '-${digits.substring(7)}';
  }
}
