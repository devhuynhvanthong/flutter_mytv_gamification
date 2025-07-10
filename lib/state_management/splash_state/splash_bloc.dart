import 'package:b2c_app_htv_phone_flutter/base/state/base_bloc.dart';

import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends BaseBloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashState()) {}
}
