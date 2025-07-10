import '../../base/state/base_state.dart';

class AppState extends BaseState {
  final bool isShowNavBar;
  final bool isHeaderTopBar;
  final bool isShowLoading;

  AppState({
    this.isShowNavBar = true,
    this.isHeaderTopBar = true,
    this.isShowLoading = false,
  });

  AppState copyWith({bool? isShowNavBar, bool? isHeaderTopBar, bool? isShowLoading}) {
    return AppState(
        isShowNavBar: isShowNavBar ?? this.isShowNavBar,
        isShowLoading: isShowLoading ?? this.isShowLoading,
        isHeaderTopBar: isHeaderTopBar ?? this.isHeaderTopBar);
  }

  @override
  List<Object?> get props => [isShowNavBar, isHeaderTopBar, isShowLoading];
}
