import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:flutter/cupertino.dart';

class BackgroundScreen extends StatelessWidget {
  const BackgroundScreen({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          child: Image.asset(AppAssets.imgBackgroundGame,
              width: width, height: height, fit: BoxFit.cover),
        ),
        child
      ],
    );
  }
}
