import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/routes.dart';

/// Extension để mở webview từ bất cứ context nào, dùng go_router
extension WebViewNavigator on BuildContext {
  /// Mở màn hình WebView với URL và tiêu đề cho nav-bar
  void pushWebView({required String url, required String title}) {
    push(Uri(path: Routes.webViewScreen, queryParameters: {
      QueryRouterParams.urlLoad: url,
      QueryRouterParams.title: title
    }).toString());
  }
}
