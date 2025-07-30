import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:ui' as ui;

import 'package:b2c_mytv_gamification_flutter/base/state/base_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/game_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/data_store.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/urls.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_reward.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/authed/authed.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/ctkm_present_map/ctkm_present_map.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mini_game.dart';
import 'package:b2c_mytv_gamification_flutter/services/secure_storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends BaseBloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashState()) {
    on<FetchInitData>(_initData);
    on<FetchGeneralToken>(_fetchGeneralToken);
    on<IncreaseCurrentPosition>(_increaseCurrentPosition);
    on<FetchMiniListGame>(_fetchMiniListGame);
  }

  final DataStorage _dataStorage = GetIt.instance.get<DataStorage>();
  final SessionManager _sessionManager = GetIt.instance.get<SessionManager>();
  final GameController _gameController = GetIt.instance.get<GameController>();

  void _increaseCurrentPosition(
      IncreaseCurrentPosition event, Emitter<SplashState> emit) {
    if (state.currentPosition.inSeconds < 100) {
      Duration nextValue = state.currentPosition + event.duration;
      if (nextValue.inSeconds > 99 && !_dataStorage.isLoadedImages()) {
        nextValue = Duration(seconds: 99);
      }
      emit(state.copyWith(currentPosition: nextValue));
    }
  }

  Future<void> _fetchMiniListGame(
      FetchMiniListGame event, Emitter<SplashState> emit) async {
    _gameController.pushLogDNative("_fetchGeneralToken");
    return postRequester(Urls.initGameStore,
        isShowLoading: false,
        fromJsonT: (obj) => MiniGame.fromJson(obj as Map<String, dynamic>),
        onError: (_) {
          emit(state.copyWith(isErrorApi: true));
        },
        onFailed: (_) {
          emit(state.copyWith(isErrorApi: true));
        },
        onSuccess: (response) {
          if (response == null) return;

          _dataStorage.miniGame = response;
          final rewards = response.ctkmPresentMap;
          if (rewards != null && rewards.isNotEmpty == true) {
            add(IncreaseCurrentPosition(Duration(seconds: 2)));
            _loadImages(rewards);
          } else {
            add(IncreaseCurrentPosition(Duration(seconds: 50)));
          }
        });
  }

  Future<void> _fetchGeneralToken(
      FetchGeneralToken event, Emitter<SplashState> emit) async {
    _gameController.pushLogDNative("_fetchGeneralToken");
    return postRequester(Urls.generateAuthed,
        isShowLoading: false,
        isReAuthenticate: false,
        fromJsonT: (obj) => Authed.fromJson(obj as Map<String, dynamic>),
        onError: (_) {
          emit(state.copyWith(isErrorApi: true));
        },
        onFailed: (_) {
          emit(state.copyWith(isErrorApi: true));
        },
        onSuccess: (response) async {
          if (response == null) {
            return emit(state.copyWith(isErrorApi: true));
          }
          _sessionManager.authed = response;
          _gameController.pushGameAuthed();
          emit(state.copyWith(
              currentPosition: state.currentPosition + Duration(seconds: 30)));
          add(FetchMiniListGame());
          // await _loadDataSample(emit);
        });
  }

  Future<void> _initData(FetchInitData event, Emitter<SplashState> emit) async {
    add(FetchGeneralToken());

    // await _loadDataSample(emit);
  }

  Future<void> _loadDataSample(Emitter<SplashState> emit) async {
    final String response =
        await rootBundle.loadString(AppAssets.sampleMiniGame);
    final MiniGame data = MiniGame.fromJson(json.decode(response));
    _dataStorage.miniGame = data;

    final rewards = data.ctkmPresentMap;
    if (rewards != null && rewards.isNotEmpty == true) {
      add(IncreaseCurrentPosition(Duration(seconds: 2)));
      _loadImages(rewards);
    } else {
      add(IncreaseCurrentPosition(Duration(seconds: 50)));
    }
  }

  Future<void> _loadImages(List<CtkmPresentMap> listRewards) async {
    List<ui.Image> images = [];
    int index = 0;
    for (var item in listRewards) {
      log("----Load image: icon: ${item.icon}");
      if (item.getRewardType() == EnumTypeReward.wish &&
          _dataStorage.wishIndex < 0) {
        _dataStorage.wishIndex = index;
      } else {
        index++;
      }
      final image = await _loadImageFromUrl(item.icon ?? "");
      log("----Load image: image: $image");
      images.add(image);
      add(IncreaseCurrentPosition(Duration(seconds: 2)));
    }
    _dataStorage.prizeImages = images;
    log("----Load prizeImages: images: ${_dataStorage.prizeImages}");
    add(IncreaseCurrentPosition(Duration(seconds: 20)));
  }

  Future<ui.Image> _loadImageFromUrl(String url) async {
    final response = await http.get(Uri.parse(url));
    final Uint8List bytes = response.bodyBytes;
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    return frame.image;
  }
}
