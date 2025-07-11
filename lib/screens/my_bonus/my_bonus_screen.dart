import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/screens/home/app_bar.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_event.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_detail/background_detail.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_screen/background_screen.dart';
import 'package:b2c_mytv_gamification_flutter/widget/button_empty/button_empty.dart';
import 'package:b2c_mytv_gamification_flutter/widget/empty/empty_widget.dart';
import 'package:b2c_mytv_gamification_flutter/widget/top_header_detail/top_header_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'tab_bonus.dart';
import 'tab_history.dart';

class MyBonusScreen extends StatefulWidget {
  const MyBonusScreen({super.key, required this.remainTimes});
  final int remainTimes;

  @override
  State<StatefulWidget> createState() {
    return _MyBonusScreenState();
  }
}

class _MyBonusScreenState extends State<MyBonusScreen>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late final TabController _tabMainController;
  final ValueNotifier<int> _indexTab = ValueNotifier(0);

  @override
  void initState() {
    _tabMainController = TabController(length: 2, vsync: this);
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MyBonusBloc>().add(FetchMyBonusInitData());
      _tabMainController.addListener(() {
        if (_tabMainController.indexIsChanging) {
          _indexTab.value = _tabMainController.index;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    AppLocalizations localizations = AppLocalizations.of(context)!;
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
              child: BackgroundDetail(
                  isScrollable: false,
                  headers: SizedBox(
                    child: ValueListenableBuilder(
                        valueListenable: _indexTab,
                        builder: (_, indexSelected, __) {
                          return TabBar(
                              controller: _tabMainController,
                              isScrollable: false,
                              labelPadding: EdgeInsets.zero,
                              labelColor: Colors.white,
                              tabAlignment: TabAlignment.fill,
                              indicatorSize: TabBarIndicatorSize.tab,
                              dividerHeight: 0,
                              indicatorColor: Colors.transparent,
                              tabs: [
                                Tab(
                                    key: Key('bonusTab'),
                                    child: TopHeaderDetail(
                                        isShowBackground: indexSelected == 0,
                                        title:
                                            localizations.bonus.toUpperCase(),
                                        height: 0.06.sh,
                                        fit: BoxFit.fill)),
                                Tab(
                                    key: Key('historyTab'),
                                    child: TopHeaderDetail(
                                        isShowBackground: indexSelected == 1,
                                        title:
                                            localizations.history.toUpperCase(),
                                        height: 0.06.sh,
                                        fit: BoxFit.fill)),
                              ]);
                        }),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0.035.sw, vertical: 0.01.sh),
                    child: TabBarView(
                        physics: const NeverScrollableScrollPhysics(),
                        controller: _tabMainController,
                        children: [
                          TabBonus(),
                          TabHistory(),
                        ]),
                  )),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
