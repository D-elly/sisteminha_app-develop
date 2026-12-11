import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/widgets/sisteminha_app_appbar_back.dart';
import 'widgets/error_widget_form.dart';
import 'widgets/no_internet_widget_form.dart';

class GoogleFormPage extends StatefulWidget {
  final String _formUrl;

  const GoogleFormPage({
    super.key,
    required String formUrl,
  }) : _formUrl = formUrl;

  @override
  State<GoogleFormPage> createState() => _GoogleFormPageState();
}

class _GoogleFormPageState extends State<GoogleFormPage> {
  WebViewController? _controller;

  bool _isLoading = true;
  bool _hasError = false;
  bool _noInternet = false;

  @override
  void initState() {
    super.initState();

    _checkInternetAndLoad();
  }

  Future<void> _checkInternetAndLoad() async {
    final connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      setState(() {
        _noInternet = true;
        _isLoading = false;
      });
    } else {
      _initWebView();
    }
  }

  void _initWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            setState(() {
              _isLoading = true;
              _hasError = false;
            });
          },
          onPageFinished: (url) {
            setState(() {
              _isLoading = false;
              _hasError = false;
            });
          },
          onWebResourceError: (error) {
            setState(() {
              _isLoading = false;
              _hasError = true;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(widget._formUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SisteminhaAppAppbarBack(),
      body: Stack(
        children: [
          if (_noInternet)
            NoInternetWidgetForm(
              onPressed: () async {
                setState(() {
                  _isLoading = true;
                  _noInternet = false;
                });

                await _checkInternetAndLoad();
              },
            )
          else if (_hasError)
            ErrorWidgetForm(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _hasError = false;
                });

                if (_controller != null) {
                  _controller!.loadRequest(Uri.parse(widget._formUrl));
                }
              },
            )
          else if (_controller != null)
            WebViewWidget(controller: _controller!),
          if (_isLoading)
            Container(
              color: ColorsApp.i.green50,
              child: Center(
                child: AbsorbPointer(
                  child: LoadingAnimationWidget.threeArchedCircle(
                    color: ColorsApp.i.green200,
                    size: 60,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
