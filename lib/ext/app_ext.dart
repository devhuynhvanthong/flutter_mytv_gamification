import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../repositorys/data/routes.dart';

extension StringExt on String? {
  int? toInt() {
    if (this != null && (this?.isNotEmpty ?? false)) {
      return int.parse(this!);
    } else {
      return null;
    }
  }

  bool isNullOrEmpty() {
    return this == null || (this != null ? this!.isEmpty : true);
  }
}

extension StringExt2 on String {
  String removeFirstIf(String char) {
    return startsWith(char) ? substring(1) : this;
  }
}

extension ListExt<T> on List<T>? {
  bool isNullOrEmpty() {
    return this == null || this!.isEmpty;
  }
}

extension WebViewNavigator on BuildContext {
  /// Mở màn hình WebView với URL và tiêu đề cho nav-bar
  void pushWebView({required String url, required String title}) {
    push(Uri(path: Routes.webViewScreen, queryParameters: {
      QueryRouterParams.urlLoad: url,
      QueryRouterParams.title: title
    }).toString());
  }

  void pushNewsView(String? url, {String? title}) {
    push(Uri(path: Routes.webViewScreen, queryParameters: {
      QueryRouterParams.urlLoad: url,
      QueryRouterParams.title: title
    }).toString());
  }
}
