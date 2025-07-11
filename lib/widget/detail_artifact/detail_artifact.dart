import 'package:b2c_mytv_gamification_flutter/common_widget/image/image_network.dart';
import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/ctkm_present_map/ctkm_present_map.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/spin_wheel_result/spin_wheel_result.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_detail/background_detail.dart';
import 'package:b2c_mytv_gamification_flutter/widget/button_back/button_back.dart';
import 'package:b2c_mytv_gamification_flutter/widget/top_header_detail/top_header_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailArtifactWidget extends StatefulWidget {
  const DetailArtifactWidget({super.key, required this.item});

  final SpinWheelResult item;

  @override
  State<StatefulWidget> createState() {
    return _DetailArtifactWidget();
  }
}

class _DetailArtifactWidget extends State<DetailArtifactWidget> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    return Column(
      spacing: 0.035.sh,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 20, top: 16),
            child: ButtonBackWidget(onBack: () {
              Navigator.pop(context);
            }),
          ),
        ),
        Expanded(
          child: BackgroundDetail(
              headers: TopHeaderDetail(title: localizations.detail),
              child: Column(
                children: [
                  SizedBox(
                    height: 0.27.sh,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(AppAssets.imgPolygonPopup, fit: BoxFit.fitHeight),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 0.085.sh),
                          child: ImageNetwork(widget.item.image, fit: BoxFit.fitHeight),
                        ),
                      ],
                    ),
                  )
                ],
              )),
        )
      ],
    );
  }
}
