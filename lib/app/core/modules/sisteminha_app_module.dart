import 'package:flutter/material.dart';
import 'package:provider/single_child_widget.dart';

import 'sisteminha_app_page.dart';

abstract class SisteminhaAppModule {
  final Map<String, WidgetBuilder> _routes;
  final List<SingleChildWidget>? _bindings;

  SisteminhaAppModule({
    required Map<String, WidgetBuilder> routes,
    List<SingleChildWidget>? bindings,
  })  : _routes = routes,
        _bindings = bindings;

  Map<String, WidgetBuilder> get routers {
    return _routes.map(
      (key, pageBuilder) => MapEntry(
        key,
        (_) => SisteminhaAppPage(
          bindings: _bindings,
          page: pageBuilder,
        ),
      ),
    );
  }
}
