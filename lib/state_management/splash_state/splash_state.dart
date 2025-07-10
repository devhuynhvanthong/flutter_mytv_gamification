import '../../base/state/base_state.dart';

class SplashState extends BaseState {
  final bool? isGoToHome;
  final Duration currentPosition;

  SplashState({this.isGoToHome, this.currentPosition = Duration.zero});

  SplashState copyWith({bool? isGoToHome, Duration? currentPosition}) {
    return SplashState(
        isGoToHome: isGoToHome ?? this.isGoToHome,
        currentPosition: currentPosition ?? this.currentPosition);
  }

  @override
  List<Object?> get props => [isGoToHome, currentPosition];
}
