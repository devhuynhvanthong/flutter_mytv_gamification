import 'package:b2c_app_htv_phone_flutter/repositorys/data/routes.dart';
import 'package:b2c_app_htv_phone_flutter/screens/add_play_turn/add_play_turn_screen.dart';
import 'package:b2c_app_htv_phone_flutter/screens/home/home_screen.dart';
import 'package:b2c_app_htv_phone_flutter/screens/my_bonus/my_bonus_screen.dart';
import 'package:b2c_app_htv_phone_flutter/screens/rules/rules_screen.dart';
import 'package:b2c_app_htv_phone_flutter/screens/splash/splash_screen.dart';
import 'package:b2c_app_htv_phone_flutter/screens/web_view/web_view_screen.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/splash_state/splash_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final navigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final routerConfig = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: Routes.splashScreen,
    routes: [
      GoRoute(
          path: Routes.splashScreen,
          builder: (context, state) => BlocProvider(
              create: (BuildContext context) => SplashBloc(),
              child: SplashScreen())),
      GoRoute(
          path: Routes.homeScreen,
          builder: (context, state) => BlocProvider(
              create: (BuildContext context) => SplashBloc(),
              child: HomeScreen())),
      GoRoute(
          path: Routes.addPlayTurnScreen,
          builder: (context, state) {
            return BlocProvider(
              create: (BuildContext context) => SplashBloc(),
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
            return BlocProvider(
              create: (BuildContext context) => SplashBloc(),
              child: MyBonusScreen(),
            );
          }
      ),
      GoRoute(
          path: Routes.rulesScreen,
          builder: (context, state) {
            return BlocProvider(
              create: (BuildContext context) => SplashBloc(),
              child: RulesScreen(),
            );
          }),
    ]);
