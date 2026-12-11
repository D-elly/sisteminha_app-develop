import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../styles/text_styles.dart';

class SisteminhaAppTextformField extends StatelessWidget {
  final String label;
  final String? hintText;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final void Function()? onTap;
  final bool readOnly;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry? contentPadding;
  final Color? fillColor;
  final TextStyle? style;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;

  const SisteminhaAppTextformField({
    super.key,
    required this.label,
    this.hintText,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.inputFormatters,
    this.onTap,
    this.readOnly = false,
    this.focusNode,
    this.contentPadding,
    this.fillColor,
    this.style,
    this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyles.i.textLabelFormFieldStyle,
        ),
        const SizedBox(
          height: 8,
        ),
        TextFormField(
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          controller: controller,
          validator: validator,
          obscureText: obscureText,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          onTap: onTap,
          readOnly: readOnly,
          focusNode: focusNode,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            contentPadding: contentPadding,
            fillColor: fillColor,
          ),
          style: style,
        ),
      ],
    );
  }
}
