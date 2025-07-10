import 'package:b2c_app_htv_phone_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/app_assets_image.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerGuide extends StatelessWidget {
  const PlayerGuide({
    super.key,
    required this.statusListener,
  });

  final ValueNotifier<int?> statusListener;

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    return ValueListenableBuilder(
        valueListenable: statusListener,
        builder: (_, value, __) {
          return Visibility(
              visible: value != null,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black87,
                alignment: Alignment.center,
                child: GestureDetector(
                  onTap: () {},
                  child: AspectRatio(
                    aspectRatio: 1.6,
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                          vertical: 40, horizontal: 10),
                      child: Column(
                        spacing: 15,
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset((value ?? 0) > 1
                              ? AppAssets.imgTimeShiftGuide
                              : AppAssets.imgLightGuide),
                          OutlinedButton(
                              onPressed: () {
                                if ((value ?? 1) > 1) {
                                  statusListener.value = null;
                                } else {
                                  statusListener.value = (value ?? 1) + 1;
                                }
                              },
                              style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      AppTheme.radiusDefault),
                                ),
                                side: BorderSide(color: Colors.white),
                              ),
                              child: Text(
                                localizations.skip,
                                style: TextStyle(
                                    fontSize: 15.sp, color: Colors.white),
                              ))
                        ],
                      ),
                    ),
                  ),
                ),
              ));
        });
  }
}
