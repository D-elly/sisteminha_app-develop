import 'package:flutter/material.dart';

import '../styles/colors_app.dart';

class SisteminhaAppSearchTextField extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final String hintText;

  const SisteminhaAppSearchTextField({
    super.key,
    this.onChanged,
    required this.hintText,
  });

  @override
  State<SisteminhaAppSearchTextField> createState() =>
      _SisteminhaAppSearchTextFieldState();
}

class _SisteminhaAppSearchTextFieldState
    extends State<SisteminhaAppSearchTextField> {
  final _controller = TextEditingController();

  void _clearText() {
    _controller.clear();

    widget.onChanged?.call('');

    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      controller: _controller,
      onChanged: (value) {
        widget.onChanged?.call(value);

        setState(() {});
      },
      decoration: InputDecoration(
        hintText: widget.hintText,
        filled: true,
        fillColor: ColorsApp.i.green100,
        prefixIcon: Icon(
          Icons.search,
          color: ColorsApp.i.gray400,
        ),
        suffixIcon: _controller.text.isNotEmpty
            ? IconButton(
                icon: Icon(
                  Icons.close,
                  color: ColorsApp.i.gray400,
                ),
                onPressed: _clearText,
              )
            : null,
        prefixIconConstraints: BoxConstraints(
          minWidth: 50,
          minHeight: 50,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: ColorsApp.i.green200,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: ColorsApp.i.green200,
            width: 1,
          ),
        ),
      ),
    );
  }
}
