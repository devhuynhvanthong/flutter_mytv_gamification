import 'package:b2c_app_htv_phone_flutter/repositorys/data/app_assets_image.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:flutter/cupertino.dart';

class AvatarComment extends StatelessWidget {
  const AvatarComment({super.key, this.size});

  final double? size;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.primary,
        borderRadius: BorderRadius.all(Radius.circular(100)),
      ),
      padding: EdgeInsets.all(3),
      child: Image.asset(
        AppAssets.icHTV,
        width: size ?? 20,
        height: size ?? 20,
      ),
    );
  }
}
