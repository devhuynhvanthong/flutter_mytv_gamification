import 'package:b2c_mytv_gamification_flutter/repositorys/data/routes.dart';
import 'package:b2c_mytv_gamification_flutter/screens/add_play_turn/add_play_turn_screen.dart';
import 'package:b2c_mytv_gamification_flutter/screens/home/home_screen.dart';
import 'package:b2c_mytv_gamification_flutter/screens/my_bonus/my_bonus_screen.dart';
import 'package:b2c_mytv_gamification_flutter/screens/rules/rules_screen.dart';
import 'package:b2c_mytv_gamification_flutter/screens/splash/splash_screen.dart';
import 'package:b2c_mytv_gamification_flutter/screens/web_view/web_view_screen.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/mission_state/mission_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/splash_state/splash_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final routerConfig = GoRouter(
    navigatorKey: rootKey,
    initialLocation: Routes.splashScreen,
    routes: [
      GoRoute(
          path: Routes.splashScreen,
          builder: (context, state) => BlocProvider(
              create: (BuildContext context) => SplashBloc(),
              child: SplashScreen())),
      GoRoute(
          path: Routes.homeScreen,
          builder: (context, state) => HomeScreen()),
      GoRoute(
          path: Routes.addPlayTurnScreen,
          builder: (context, state) {
            return BlocProvider(
              create: (BuildContext context) => MissionBloc(),
              child: AddPlayTurnScreen(),
            );
          }),
      GoRoute(
          path: Routes.webViewScreen,
          builder: (context, state) {
            final urlLoad =
                state.uri.queryParameters[QueryRouterParams.urlLoad] ?? "";
            final title =
                state.uri.queryParameters[QueryRouterParams.title] ?? "";
            return WebViewScreen(url: urlLoad, title: title);
          }),
      GoRoute(
        path: Routes.myBonusScreen,
          builder: (context, state) {
            final remainTimes =
                state.uri.queryParameters[QueryRouterParams.remainTimes] ?? "0";
            return BlocProvider(
              create: (BuildContext context) => MyBonusBloc(),
              child: MyBonusScreen(remainTimes: int.tryParse(remainTimes) ?? 0),
            );
          }
      ),
      GoRoute(
          path: Routes.rulesScreen,
          builder: (context, state) {

            final remainTimes =
                state.uri.queryParameters[QueryRouterParams.remainTimes] ?? "0";
            return RulesScreen(remainTimes: int.tryParse(remainTimes) ?? 0);
          }),
    ]);
