import 'package:flutter/services.dart';

class CpfInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text;

    String digitsOnly = text.replaceAll(RegExp(r'\D'), '');

    String formatted = '';

    if (digitsOnly.isNotEmpty) {
      formatted += digitsOnly.substring(0, 1);
    }

    if (digitsOnly.length >= 2) {
      formatted += digitsOnly.substring(1, 2);
    }

    if (digitsOnly.length >= 3) {
      formatted += digitsOnly.substring(2, 3);
    }

    if (digitsOnly.length >= 4) {
      formatted += '.${digitsOnly.substring(3, 6)}';
    }

    if (digitsOnly.length >= 7) {
      formatted += '.${digitsOnly.substring(6, 9)}';
    }

    if (digitsOnly.length >= 10) {
      formatted += '-${digitsOnly.substring(9, 11)}';
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String formatCPF(String cpf) {
    String formatted = '';

    if (cpf.isNotEmpty) {
      formatted += cpf.substring(0, 1);
    }

    if (cpf.length >= 2) {
      formatted += cpf.substring(1, 2);
    }

    if (cpf.length >= 3) {
      formatted += cpf.substring(2, 3);
    }

    if (cpf.length >= 4) {
      formatted += '.${cpf.substring(3, 6)}';
    }

    if (cpf.length >= 7) {
      formatted += '.${cpf.substring(6, 9)}';
    }

    if (cpf.length >= 10) {
      formatted += '-${cpf.substring(9, 11)}';
    }

    return formatted;
  }
}
