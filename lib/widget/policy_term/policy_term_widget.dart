import 'package:b2c_app_htv_phone_flutter/common_widget/webview/webview_widget.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/urls.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../repositorys/data/routes.dart';
import '../../repositorys/style/app_color.dart';

class PolicyTermWidget extends StatelessWidget {
  const PolicyTermWidget({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    TextStyle textStyle = const TextStyle(
      fontSize: 13,
      color: AppColor.textGreySecond,
    );

    TextStyle textStyleClick = const TextStyle(
      fontSize: 14,
      color: AppColor.primary,
      decoration: TextDecoration.underline,
      overflow: TextOverflow.ellipsis,
    );
    return Expanded(
        child: RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
        style: textStyle,
        children: [
          TextSpan(text: localizations.policy_term_1, style: textStyle),
          TextSpan(
            text: localizations.term,
            style: textStyleClick,
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.pushWebView(
                  url: Urls.term,
                  title: localizations.term,
                );
              },
          ),
          TextSpan(text: localizations.policy_term_2),
          TextSpan(
            text: localizations.privacy_policy,
            style: textStyleClick,
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.pushWebView(
                  url: Urls.privatePolicy,
                  title: localizations.privacy_policy,
                );
              },
          ),
          TextSpan(text: localizations.policy_term_3, style: textStyle),
        ],
      ),
    ));
  }
}
