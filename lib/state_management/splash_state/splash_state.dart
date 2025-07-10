import '../../base/state/base_state.dart';

class SplashState extends BaseState {
  final bool? goToHome;

  SplashState({this.goToHome});

  SplashState copyWith({bool? goToHome}) {
    return SplashState(goToHome: goToHome ?? this.goToHome);
  }

  @override
  List<Object?> get props => [goToHome];
}
