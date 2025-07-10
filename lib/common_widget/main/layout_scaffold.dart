import 'dart:developer';

import 'package:b2c_app_htv_phone_flutter/repositorys/data/routes.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:b2c_app_htv_phone_flutter/router/destination.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/app_state/app_bloc.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/app_state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../repositorys/model/content_detail/content_detail.dart';
import '../../screens/player_vod/player_vod.dart';
import '../../state_management/vod_state/vod_bloc.dart';
import '../../state_management/vod_state/vod_state.dart';
import 'htv_app_bar.dart';
import 'bottom_navigation_bar.dart';

class LayoutScaffold extends StatelessWidget {
  const LayoutScaffold({Key? key, required this.navigationShell})
      : super(key: key ?? const ValueKey('LayoutScaffold'));

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final isShowAppBar = navigationShell.currentIndex != 2;
    return Stack(
      children: [
        Scaffold(
            resizeToAvoidBottomInset: false,
            appBar: isShowAppBar &&
                    context.select<AppBloc, bool>(
                        (bloc) => bloc.state.isHeaderTopBar)
                ? HtvAppBar(
                    onSearchPressed: () {},
                    onNotificationsPressed: () {},
                    onAccountPressed: () {
                      context.push(Routes.accountsScreen);
                    },
                  )
                : null,
            backgroundColor: AppColor.appBarColor,
            body: navigationShell,
            bottomNavigationBar: BlocSelector<AppBloc, AppState, bool>(
              selector: (state) => state.isShowNavBar,
              builder: (BuildContext context, bool isShowNavBar) {
                return Visibility(
                  maintainState: true,
                  visible: isShowNavBar,
                  child: BottomNavigationAppBar(
                    navigationShell: navigationShell,
                    destinations: destinations,
                  ),
                );
              },
            )),
        BlocSelector<VodBloc, VodState, ContentDetail?>(
            selector: (state) => state.contentDetail,
            builder: (BuildContext vodBloc, state) {
              return Visibility(
                visible: state != null,
                child: PlayerVodScreen(
                  key: ValueKey('PlayerVodScreen'),
                ),
              );
            })
      ],
    );
  }
}
