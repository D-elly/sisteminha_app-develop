import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class SisteminhaAppPage extends StatelessWidget {
  final WidgetBuilder _page;
  final List<SingleChildWidget>? _bindings;

  const SisteminhaAppPage({
    super.key,
    required WidgetBuilder page,
    List<SingleChildWidget>? bindings,
  })  : _page = page,
        _bindings = bindings;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: _bindings ?? [Provider(create: (_) => Object())],
      child: Builder(
        builder: (context) => _page(context),
      ),
    );
  }
}
