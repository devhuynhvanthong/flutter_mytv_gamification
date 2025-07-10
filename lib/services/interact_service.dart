import 'package:b2c_app_htv_phone_flutter/ext/app_ext.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/urls.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/enum/enum_like_status_vod.dart';
import 'package:b2c_app_htv_phone_flutter/utils/extension/app_ext.dart';
import 'package:get_it/get_it.dart';
import 'package:share_plus/share_plus.dart';

import '../repositorys/model/like_action/like_action.dart';
import 'api_service.dart';

class InteractService {
  static final ApiService _apiService = GetIt.instance<ApiService>();

  static Future<void> getLinkShare(
      String contentId, String typeId, String? seriesId,
      {bool isShowLoading = true}) async {
    Map<String, dynamic> queryParameters = {};
    queryParameters["content_id"] = contentId;
    queryParameters["type_id"] = typeId;
    AppController.showLoading();
    return _apiService.getRequest(Urls.getLinkShare,
        fromJsonT: (obj) => obj as String,
        queryParameters: queryParameters,
        onSuccess: (data) {
          SharePlus.instance.share(ShareParams(text: data));
        },
        onFinally: () {
          AppController.dismissLoading();
        });
  }

  static Future<void> reactContent(
      EnumLikeStatusVod action, String? contentId, String typeId,
      {required Function(LikeAction?) onSuccess, String? partition}) async {
    if (contentId.isNullOrEmpty()) return;
    final Map<String, dynamic> data = {};
    data["type_id"] = typeId;
    data["action"] = action.value;
    if (!partition.isNullOrEmpty()) data["partition"] = partition;
    return _apiService.postRequester(Urls.likeActionVod.format([contentId]),
        data: data,
        fromJsonT: (obj) => LikeAction.fromJson(obj as Map<String, dynamic>),
        onSuccess: onSuccess);
  }
}
