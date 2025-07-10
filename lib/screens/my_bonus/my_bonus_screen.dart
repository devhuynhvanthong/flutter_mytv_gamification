import 'package:flutter/cupertino.dart';

class MyBonusScreen extends StatefulWidget {
  const MyBonusScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyBonusScreenState();
  }

}

class _MyBonusScreenState extends State<MyBonusScreen> with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Text('MyBonusScreen');
  }

  @override
  bool get wantKeepAlive => true;

}