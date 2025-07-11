import '../../base/state/base_state.dart';

class SplashState extends BaseState {
  final bool? isErrorApi;
  final Duration currentPosition;

  SplashState({this.isErrorApi, this.currentPosition = Duration.zero});

  SplashState copyWith({bool? isErrorApi, Duration? currentPosition}) {
    return SplashState(
        isErrorApi: isErrorApi ?? this.isErrorApi,
        currentPosition: currentPosition ?? this.currentPosition);
  }

  @override
  List<Object?> get props => [isErrorApi, currentPosition];
}
