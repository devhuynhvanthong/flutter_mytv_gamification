import 'package:b2c_mytv_gamification_flutter/repositorys/data/urls.dart';
import 'package:b2c_mytv_gamification_flutter/screens/home/app_bar.dart';
import 'package:b2c_mytv_gamification_flutter/screens/web_view/web_view_screen.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_screen/background_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RulesScreen extends StatefulWidget {
  const RulesScreen({super.key, required this.remainTimes});

  final int remainTimes;

  @override
  State<StatefulWidget> createState() {
    return _RulesScreenState();
  }
}

class _RulesScreenState extends State<RulesScreen>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BackgroundScreen(
      child: SafeArea(
        child: Column(
          spacing: 0.02.sh,
          children: [
            Padding(
              padding:
              EdgeInsets.symmetric(horizontal: 0.06.sw, vertical: 0.01.sh),
              child: AppBarHome(
                  count: widget.remainTimes,
                  onBack: () {
                    Navigator.pop(context);
                  }),
            ),
            Expanded(
              child: WebViewScreen(Urls.webViewRules),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
