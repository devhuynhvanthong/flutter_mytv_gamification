import 'package:b2c_app_htv_phone_flutter/router/destination.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BottomNavigationAppBar extends StatefulWidget {
  const BottomNavigationAppBar(
      {required this.navigationShell, required this.destinations, super.key});

  final StatefulNavigationShell navigationShell;
  final List<Destination> destinations;

  @override
  State<StatefulWidget> createState() {
     return _BottomNavigationAppBarState();
  }

}
class _BottomNavigationAppBarState extends State<BottomNavigationAppBar> with AutomaticKeepAliveClientMixin{

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Container(
      height: 55.h,
      padding: EdgeInsets.zero,
      child: NavigationBar(
        selectedIndex: widget.navigationShell.currentIndex,
        onDestinationSelected: widget.navigationShell.goBranch,
        destinations: destinations.map((destination) {
          return NavigationDestination(
            label: '',
            icon: destination.unSelected,
            selectedIcon: destination.selected,
          );
        }).toList(),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}



