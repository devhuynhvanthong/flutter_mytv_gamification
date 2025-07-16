import 'package:b2c_mytv_gamification_flutter/repositorys/model/artifact_detail/artifact_detail.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mission/mission.dart';

import '../../base/state/base_state.dart';

class DetailArtifactState extends BaseState {
  final ArtifactDetail? artifactDetail;

  DetailArtifactState({this.artifactDetail});

  DetailArtifactState copyWith({ArtifactDetail? artifactDetail}) {
    return DetailArtifactState(
        artifactDetail: artifactDetail ?? this.artifactDetail);
  }

  @override
  List<Object?> get props => [artifactDetail];
}
