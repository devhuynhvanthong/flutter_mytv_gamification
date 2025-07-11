import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';

class WebViewScreen extends StatefulWidget {
  final String url;
  final String title;
  const WebViewScreen({super.key, required this.url, required this.title});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    // Thiết lập WebViewController
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.colorBackgroundCommon,
        elevation: 0,
        centerTitle: true,
        // iconTheme: const IconThemeData(color: AppColor.primary),
        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
