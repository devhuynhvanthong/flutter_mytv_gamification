import 'package:b2c_mytv_gamification_flutter/common_widget/loading/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';

class WebViewScreen extends StatefulWidget {
  final String url;

  const WebViewScreen(this.url, {super.key, required});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen>
    with AutomaticKeepAliveClientMixin {
  late final WebViewController _controller;
  final ValueNotifier<bool> _isLoading = ValueNotifier(true);

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setBackgroundColor(Colors.transparent)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) {
          _isLoading.value = false;
        },
      ))
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Stack(children: [
      WebViewWidget(controller: _controller),
      ValueListenableBuilder(
          valueListenable: _isLoading,
          builder: (_, bool value, __) {
            return Visibility(
                visible: value,
                child: LoadingProgressIndicator(isBackground: false));
          })
    ]);
  }

  @override
  bool get wantKeepAlive => true;
}
