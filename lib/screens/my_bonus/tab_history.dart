import 'package:b2c_mytv_gamification_flutter/common_widget/image/image_network.dart';
import 'package:b2c_mytv_gamification_flutter/common_widget/loading/loading_widget.dart';
import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/routes.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_history_item.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/history_item/history_item.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_theme.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_event.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_state.dart';
import 'package:b2c_mytv_gamification_flutter/widget/button_empty/button_empty.dart';
import 'package:b2c_mytv_gamification_flutter/widget/empty/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class TabHistory extends StatefulWidget {
  const TabHistory({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TabHistoryState();
  }
}

class _TabHistoryState extends State<TabHistory>
    with AutomaticKeepAliveClientMixin {

  final ScrollController _scrollController = ScrollController();
  bool isLoadedData = false;

  void _onScroll() {
    if (!_scrollController.hasClients && isLoadedData) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    final delta = 50;

    if (maxScroll - currentScroll <= delta) {
      isLoadedData = false;
      context.read<MyBonusBloc>().add(LoadMoreHistory());
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _scrollController.addListener(_onScroll);
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    AppLocalizations localizations = AppLocalizations.of(context)!;

    return BlocSelector<MyBonusBloc, MyBonusState, List<HistoryItem>?>(
      selector: (state) => state.history,
      builder: (BuildContext context, state) {
        List<HistoryItem>? history = state;
        if (history == null) {
          return Container(
              height: double.infinity,
              alignment: Alignment.center,
              child: LoadingProgressIndicator(
                  isBackground: false));
        }

        if (history.isEmpty) {
          return Center(
            child: Column(
              spacing: 15,
              mainAxisSize: MainAxisSize.min,
              children: [
                EmptyWidget(
                    title: localizations.text_title_empty_history,
                    subTitle: localizations.text_subtitle_empty_history),
                ButtonEmptyWidget(
                  text: localizations.text_button_empty_history,
                  onTap: () =>
                      context.pushReplacement(Routes.addPlayTurnScreen),
                )
              ],
            ),
          );
        }
        isLoadedData = true;
        return ListView.separated(
          shrinkWrap: true,
          controller: _scrollController,
          physics: const ScrollPhysics(),
          separatorBuilder: (_, __) => SizedBox(height: 0.015.sh),
          itemCount: history.length,
          itemBuilder: (_, index) {
            final HistoryItem item = history[index];
            final isIncreaseTurn =
                item.getType() == EnumTypeHistoryItem.increaseTurn;
            return Container(
              decoration: BoxDecoration(
                color: AppColor.backgroundMissionItem,
                borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                    spacing: 5,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ImageNetwork(item.getImage(),
                          width: 40, height: 40, fit: BoxFit.contain),
                      Expanded(
                          flex: 60,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 5,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(item.name ?? '',
                                  style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.bold)),
                              Text(item.createDate ?? '',
                                  style: TextStyle(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey))
                            ],
                          )),
                      Visibility(
                          visible:
                              item.getType() != EnumTypeHistoryItem.artifact,
                          child: Text(
                              style: TextStyle(
                                  color: isIncreaseTurn
                                      ? AppColor.textTurnMission
                                      : Colors.grey),
                              "${isIncreaseTurn ? '+' : '-'}${item.quantity ?? 'NAN'} ${localizations.play_turn}")),
                    ]),
              ),
            );
          },
        );
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
