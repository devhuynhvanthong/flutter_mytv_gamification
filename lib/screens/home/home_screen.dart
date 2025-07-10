import 'package:b2c_app_htv_phone_flutter/repositorys/controller/popup_controller.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/data_store.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/enum/enum_popup_success_game.dart';
import 'package:b2c_app_htv_phone_flutter/widget/footer_navigation_widget.dart/footer_navigation_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  final DataStorage _dataStorage = GetIt.instance.get<DataStorage>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      int countTurnFirstDay = _dataStorage.miniGame.popupTimes ?? 0;
      if(countTurnFirstDay > 0) {
        PopupController.showPopupSuccessGame(type: EnumPopupSuccessGame.addTurnFirstDay, onButtonClick: () {
          Navigator.of(context).pop();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Stack(children: [
      Image.asset(AppAssets.imgBackground,
          width: double.infinity, height: double.infinity),
      SafeArea(
          child: Column(children: [
            Expanded(child: SizedBox.shrink()),
            FooterNavigationWidget(),
          ]))
    ]);
  }

  @override
  bool get wantKeepAlive => true;
}
