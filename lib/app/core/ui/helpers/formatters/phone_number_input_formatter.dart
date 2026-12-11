import 'package:flutter/services.dart';

class PhoneNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text;

    String digitsOnly = text.replaceAll(RegExp(r'\D'), '');

    String formatted = '';

    if (digitsOnly.isNotEmpty) {
      formatted += '(${digitsOnly.substring(0, 2)}';
    }

    if (digitsOnly.length >= 3) {
      formatted += ') ${digitsOnly.substring(2, 7)}';
    }

    if (digitsOnly.length >= 8) {
      formatted += '-${digitsOnly.substring(7, 11)}';
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String formatNumber(String number) {
    String formatted = '';

    if (number.isNotEmpty) {
      formatted += '(${number.substring(0, 2)}';
    }

    if (number.length >= 3) {
      formatted += ') ${number.substring(2, 7)}';
    }

    if (number.length >= 8) {
      formatted += '-${number.substring(7, 11)}';
    }

    return formatted;
  }
}
