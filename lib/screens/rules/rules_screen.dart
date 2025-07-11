import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_theme.dart';
import 'package:b2c_mytv_gamification_flutter/screens/home/app_bar.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_event.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_detail/background_detail.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_screen/background_screen.dart';
import 'package:b2c_mytv_gamification_flutter/widget/top_header_detail/top_header_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
                  headers: TopHeaderDetail(
                      title: localizations.title_rules.toUpperCase(),
                      height: 0.06.sh,
                      fit: BoxFit.fill),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 0.035.sw, vertical: 0.03.sh),
                    child: Container(
                      padding: EdgeInsets.all(0.05.sw),
                      height: double.infinity,
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColor.backGroundWebViewTop,
                                AppColor.backGroundWebViewBetween,
                                AppColor.backGroundWebViewBottom,
                                AppColor.backGroundWebViewBottom,
                              ]),
                          borderRadius: BorderRadius.circular(AppTheme.radiusDefault * 1.5)),
                      child: SingleChildScrollView(
                        child: Text(
                          style: TextStyle(color: Colors.white, fontSize: 15.sp),
                            "Lorem ipsum dolor sit amet consectetur. Vel sed convallis enim ac nulla nibh hac non. Sapien urna netus elit nec est. Eget elementum orci odio sodales interdum lacus sed ullamcorper risus. Leo interdum justo ultrices ut ut a ultrices orci. Nullam risus viverra urna odio. Hac risus orci arcu facilisis turpis integer eu. Enim diam placerat libero arcu enim nulla amet faucibus iaculis. Tristique metus penatibus at lobortis egestas nec tincidunt urna. Egestas in tortor mauris pretium risus sodales posuere. Justo ut lorem tellus fringilla ut. Adipiscing pulvinar euismod turpis donec eget. Luctus venenatis sed consequat proin libero. Imperdiet a feugiat ut et ac pellentesque montes magna. Dui dapibus montes quam neque et. Nunc lacinia convallis eget eleifend purus felis tristique. Lorem ipsum dolor sit amet consectetur. Vel sed convallis enim ac nulla nibh hac non. Sapien urna netus elit nec est. Eget elementum orci odio sodales interdum lacus sed ullamcorper risus. Leo interdum justo ultrices ut ut a ultrices orci. Nullam risus viverra urna odio. Hac risus orci arcu facilisis turpis integer eu. Enim diam placerat libero arcu enim nulla amet faucibus iaculis. Tristique metus penatibus at lobortis egestas nec tincidunt urna. Egestas in tortor mauris pretium risus sodales posuere. Justo ut lorem tellus fringilla ut. Adipiscing pulvinar euismod turpis donec eget. Luctus venenatis sed consequat proin libero. Imperdiet a feugiat ut et ac pellentesque montes magna. Dui dapibus montes quam neque et. Nunc lacinia convallis eget eleifend purus felis tristique."),
                      ),
                    ),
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
