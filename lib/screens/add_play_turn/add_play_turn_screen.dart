import 'package:flutter/cupertino.dart';

class AddPlayTurnScreen extends StatefulWidget {
  const AddPlayTurnScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AddPlayTurnScreenState();
  }

}

class _AddPlayTurnScreenState extends State<AddPlayTurnScreen> with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Text('AddPlayTurnScreen');
  }

  @override
  bool get wantKeepAlive => true;

}