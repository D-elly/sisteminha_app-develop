import 'package:flutter/material.dart';

class SisteminhaAppButton extends StatelessWidget {
  final String? label;
  final Widget? labelAndIcon;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final BorderSide? borderSide;

  const SisteminhaAppButton({
    super.key,
    required this.onPressed,
    this.label,
    this.labelAndIcon,
    this.width,
    this.height = 51,
    this.backgroundColor,
    this.foregroundColor,
    this.borderSide,
  }) : assert(
          label != null ? labelAndIcon == null : true,
          'label não pode ser enviado em conjunto com labelAndIcon',
        );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          side: borderSide,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: label != null ? Text(label!) : labelAndIcon,
      ),
    );
  }
}
