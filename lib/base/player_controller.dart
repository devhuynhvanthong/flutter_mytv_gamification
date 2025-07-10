import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../repositorys/controller/app_controller.dart';
import '../repositorys/enum/plugin_native/enum_query_view.dart';

abstract class PlayerController {
  final ValueNotifier<bool> isPlaying = ValueNotifier(false);
  final ValueNotifier<bool> isShowActionController = ValueNotifier(false);
  final ValueNotifier<bool> isFullScreen = ValueNotifier(false);
  final ValueNotifier<Duration> duration = ValueNotifier(Duration.zero);
  final ValueNotifier<bool> isPip = ValueNotifier(false);
  final ValueNotifier<Duration> currentPosition = ValueNotifier(Duration.zero);
  bool isTouchTimeShift = false;

  bool _isFullScreenPip = false;
  late Timer? _hideTimer;

  @protected
  void onListenerMethodCall(MethodCall call) {
    switch (call.method) {
      case QueryNativeEventType.pipMode:
        _handlePipMode(call);
        break;
      case QueryNativeEventType.playingStatus:
        _handlePlayingStatus(call);
        break;
      case QueryNativeEventType.getDuration:
        _handleGetDuration(call);
        break;
      case QueryNativeEventType.getCurrentPosition:
        handleGetCurrentPosition(call);
        break;
    }
  }

  @protected
  void handleGetCurrentPosition(MethodCall call) {
    int milliseconds = call.arguments ?? 0;
    if (!isShowActionController.value || isTouchTimeShift) {
      return;
    }
    if (milliseconds <= 0) {
      currentPosition.value = Duration.zero;
    } else {
      currentPosition.value = Duration(milliseconds: milliseconds);
    }
  }

  void closeGuide();

  PlayerController() {
    actionPluginPlayer().setMethodCallHandler((call) async {
      onListenerMethodCall(call);
    });
  }

  void _handlePlayingStatus(MethodCall call) {
    bool? isPlayingStatus = call.arguments;
    if (isPlayingStatus != null) {
      isPlaying.value = isPlayingStatus;
    }
  }

  void _handlePipMode(MethodCall call) {
    bool? isPipMode = call.arguments[QueryNativeEventType.pipMode];
    if (isPipMode != null) {
      if (isPipMode) {
        isPip.value = true;
        _handleFullScreenPip();
      } else {
        isPip.value = false;
        _handleExitPip();
      }
    }
  }

  void _handleFullScreenPip() {
    _isFullScreenPip = isFullScreen.value;
    isShowActionController.value = false;

    if (!_isFullScreenPip) {
      isFullScreen.value = true;
      AppController.enterFullScreen(isRotateScreen: _isFullScreenPip);
    } else {
      closeGuide();
    }
  }

  void _handleExitPip() {
    if (!_isFullScreenPip) {
      AppController.exitFullScreen(isRotatePortrait: false);
      _isFullScreenPip = false;
      Future.delayed(Duration(milliseconds: 150), () {
        isFullScreen.value = false;
      });
    }
  }

  MethodChannel actionPluginPlayer();

  void pause() {
    pushEventNative(QueryNativeEventType.pause);
  }

  void play([bool isSeekTopLive = false]) {
    pushEventNative(QueryNativeEventType.play, params: isSeekTopLive);
  }

  void showActionController() {
    isShowActionController.value = true;
  }

  void seekTo(Duration duration) {
    pushEventNative(QueryNativeEventType.seekTo,
        params: duration.inMilliseconds);
  }

  void hideActionController() {
    if (!isPlaying.value) {
      return;
    }
    isShowActionController.value = false;
  }

  void toggleControls() {
    if (!isShowActionController.value) {
      isShowActionController.value = true;
    }
    try {
      _hideTimer?.cancel();
    } catch (_) {}

    if (isShowActionController.value) {
      _hideTimer = Timer(const Duration(seconds: 5), () {
        hideActionController();
      });
    }
  }

  void setupDataPlay(String url) {
    pushEventNative(QueryNativeEventType.initPlayer, params: {
      QueryNativeEventType.videoUrl: url,
    });
  }

  void resetTimer() {
    try {
      _hideTimer?.cancel();
    } catch (_) {}
    _hideTimer = Timer(const Duration(seconds: 5), () {
      hideActionController();
    });
  }

  void destroy() {
    pushEventNative(QueryNativeEventType.destroy);
  }

  void dispose() {
    destroy();
    isPlaying.dispose();
    isShowActionController.dispose();
    isFullScreen.dispose();
    _hideTimer?.cancel();
    currentPosition.dispose();
  }

  @protected
  Future<void> pushEventNative(String action, {dynamic params}) async {
    try {
      await actionPluginPlayer().invokeMethod(action, params);
    } on PlatformException catch (e) {
      log(e.toString());
    }
  }

  void _handleGetDuration(MethodCall call) {
    int milliseconds = call.arguments ?? 0;
    if (milliseconds <= 0) {
      duration.value = Duration.zero;
    } else {
      duration.value = Duration(milliseconds: milliseconds);
    }
  }

  void onBackPress() {
    if(isFullScreen.value && !isPip.value) {
      exitFullPlayer();
    }
  }

  void enterFullPlayer([isShowBottomBar = true]) {
    isFullScreen.value = true;
    Future.delayed(Duration(milliseconds: 150), () {
      AppController.enterFullScreen(isBottomBar: isShowBottomBar, isRotateScreen: true);
    });
  }

  void exitFullPlayer() {
    AppController.exitFullScreen();
    Future.delayed(Duration(milliseconds: 150), () {
      isFullScreen.value = false;
    });
  }

  void pushClickFullAction([isShowBottomBar = true]) {
    resetTimer();
    if (isFullScreen.value) {
      exitFullPlayer();
    } else {
      enterFullPlayer(isShowBottomBar);
    }
  }
}
