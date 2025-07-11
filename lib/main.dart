import 'package:b2c_mytv_gamification_flutter/common_widget/loading/loading_widget.dart';
import 'package:b2c_mytv_gamification_flutter/di/get_it_setup.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_mytv_gamification_flutter/router/router_config.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/app_state/app_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/app_state/app_state.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'l10n/generated/app_localizations.dart';

final Stopwatch appStopwatch = Stopwatch()..start();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  await AppController.setupPortrait();

  runApp(MultiBlocProvider(providers: [
    BlocProvider<AppBloc>(create: (_) => AppBloc()),
    BlocProvider<HomeBloc>(create: (_) => HomeBloc()),
  ], child: AppInitializer()));
}

class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AppInitializer();
  }
}

class _AppInitializer extends State<AppInitializer>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);

    return ScreenUtilInit(
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp.router(
            theme: ThemeData(
                textTheme: GoogleFonts.interTextTheme(),
                useMaterial3: true,
                scaffoldBackgroundColor: Colors.black,
                colorScheme: ColorScheme.fromSeed(
                  seedColor: Colors.black,
                  brightness: Brightness.dark,
                  surface: Colors.black,
                )),
            routerConfig: routerConfig,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('vi'),
            debugShowCheckedModeBanner: false,
            builder: (context, child) {
              return Scaffold(
                  body: Stack(children: [
                child ?? SizedBox.shrink(),
                BlocSelector<AppBloc, AppState, bool>(
                  selector: (state) => state.isShowLoading,
                  builder: (context, isShowLoading) {
                    if (isShowLoading) {
                      FocusScope.of(context).unfocus();
                      return LoadingProgressIndicator();
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ]));
            }));
  }

  @override
  bool get wantKeepAlive => true;
}
