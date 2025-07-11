import 'package:b2c_mytv_gamification_flutter/state_management/app_state/app_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../base/state/base_bloc.dart';
import 'app_state.dart';

class AppBloc extends BaseBloc<AppEvent, AppState> {
  AppBloc() : super(AppState()) {
    on<SetIsShowNavBar>(_setIsShowNavBar);
    on<SetIsHeaderTopBar>(_setIsHeaderTopBar);
    on<SetActionBar>(_setActionBar);
    on<ShowLoading>(_handleLoading);
  }

  void _setIsShowNavBar(SetIsShowNavBar event, Emitter<AppState> emit) {
    if (state.isShowNavBar != event.isShowNavBar) {
      emit(state.copyWith(isShowNavBar: event.isShowNavBar));
    }
  }

  void _setIsHeaderTopBar(SetIsHeaderTopBar event, Emitter<AppState> emit) {
    if (state.isHeaderTopBar != event.isHeaderTopBar) {
      emit(state.copyWith(isHeaderTopBar: event.isHeaderTopBar));
    }
  }

  void _setActionBar(SetActionBar event, Emitter<AppState> emit) {
    emit(state.copyWith(
        isHeaderTopBar: event.isHeaderTopBar,
        isShowNavBar: event.isHeaderTopBar));
  }

  void _handleLoading(ShowLoading event, Emitter<AppState> emit) {
    emit(state.copyWith(isShowLoading: event.isShowLoading));
  }
}
