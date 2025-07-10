import 'package:flutter/cupertino.dart';

class RulesScreen extends StatefulWidget {
  const RulesScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _RulesScreenState();
  }

}

class _RulesScreenState extends State<RulesScreen> with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Text('RulesScreen');
  }

  @override
  bool get wantKeepAlive => true;

}