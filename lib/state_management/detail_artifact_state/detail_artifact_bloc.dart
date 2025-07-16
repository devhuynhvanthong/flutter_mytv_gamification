import 'dart:convert';

import 'package:b2c_mytv_gamification_flutter/base/state/base_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/urls.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/artifact_detail/artifact_detail.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/artifact_detail/voucher/voucher.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mission/mission.dart';
import 'package:b2c_mytv_gamification_flutter/router/router_config.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_event.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'detail_artifact_event.dart';
import 'detail_artifact_state.dart';

class DetailArtifactBloc
    extends BaseBloc<DetailArtifactEvent, DetailArtifactState> {
  DetailArtifactBloc() : super(DetailArtifactState()) {
    on<FetchArtifactDetail>(_fetchDetailArtifact);
  }

  Future<void> _fetchDetailArtifact(
      FetchArtifactDetail event, Emitter<DetailArtifactState> emit) {
    return postRequester(Urls.getDetailReward,
        fromJsonT: (obj) => ArtifactDetail.fromJson(obj as Map<String, dynamic>),
        data: {
          "giftId": event.giftId,
          "transactionId": event.transactionId
        },
        onSuccess: (response) {
          if (response != null) {
            emit(state.copyWith(artifactDetail: response));
          }
        });
  }
}
