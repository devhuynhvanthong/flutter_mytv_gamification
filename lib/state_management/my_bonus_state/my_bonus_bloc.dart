import 'dart:async';
import 'dart:convert';

import 'package:b2c_mytv_gamification_flutter/base/state/base_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/urls.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/history_item/history_item.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'my_bonus_event.dart';
import 'my_bonus_state.dart';

class MyBonusBloc extends BaseBloc<MyBonusEvent, MyBonusState> {
  MyBonusBloc() : super(MyBonusState()) {
    on<FetchMyBonusInitData>(_initData);
    on<FetchMyBonus>(_fetchMyBonus);
    on<FetchHistory>(_fetchHistory);
    on<LoadMoreHistory>(_fetchLoadMoreHistory);
  }

  int page = 0;
  final String limit = "30";
  bool isEndHistoryData = false;

  Future<void> _initData(
      FetchMyBonusInitData event, Emitter<MyBonusState> emit) async {
    add(FetchMyBonus());
    add(FetchHistory());
    // await _loadHistoryDataSample(emit);
    // await _loadBonusDataSample(emit);
  }

  Future<void> _fetchMyBonus(
      FetchMyBonus event, Emitter<MyBonusState> emit) async {
    return postRequester(Urls.getHistoryBonus,
        data: {"page": "0", "limit": limit, "myReward": "1"},
        fromJsonT: (obj) =>
            (obj as List).map((e) => HistoryItem.fromJson(e)).toList(),
        onSuccess: (response) async {
          emit(state.copyWith(myBonus: response ?? []));
        },
        isShowError: false,
        onFailed: (_) {
          emit(state.copyWith(myBonus: []));
        },
        onError: (error) {
          emit(state.copyWith(myBonus: []));
        });
  }

  Future<void> _fetchLoadMoreHistory(
      LoadMoreHistory event, Emitter<MyBonusState> emit) async {
    page++;
    return add(FetchHistory());
    // return _loadHistoryDataSample(emit);
  }

  Future<void> _fetchHistory(
      FetchHistory event, Emitter<MyBonusState> emit) async {
    if(isEndHistoryData) return;
    return postRequester(Urls.getHistoryBonus,
        data: {"page": page.toString(), "limit": limit},
        fromJsonT: (obj) =>
            (obj as List).map((e) => HistoryItem.fromJson(e)).toList(),
        onSuccess: (response) async {
          List<HistoryItem> historyCurrent = state.history ?? [];
          if (response != null) {
            historyCurrent = [...historyCurrent, ...response];
          }
          if(response == null || response.isEmpty) {
            isEndHistoryData = true;
          }
          emit(state.copyWith(history: historyCurrent));
        },
        isShowError: false,
        onFailed: (_) {
          emit(state.copyWith(history: state.history ?? []));
        },
        onError: (error) {
          emit(state.copyWith(history: state.history ?? []));
        });
  }

  Future<void> _loadHistoryDataSample(Emitter<MyBonusState> emit) async {
    final String response =
        await rootBundle.loadString(AppAssets.sampleHistory);
    final List<HistoryItem> data = (json.decode(response) as List)
        .map((e) => HistoryItem.fromJson(e))
        .toList();

    final currentHistory = state.history ?? [];
    final newHistory = [...currentHistory, ...data];
    return emit(state.copyWith(history: newHistory));
  }

  Future<void> _loadBonusDataSample(Emitter<MyBonusState> emit) async {
    final String response =
        await rootBundle.loadString(AppAssets.sampleHistory);
    final List<HistoryItem> data = (json.decode(response) as List)
        .map((e) => HistoryItem.fromJson(e))
        .toList();
    return emit(state.copyWith(myBonus: data));
  }
}
