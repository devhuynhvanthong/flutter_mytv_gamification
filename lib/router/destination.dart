import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../repositorys/style/app_color.dart';

class Destination {
  const Destination({required this.selected, required this.unSelected});

  final Widget selected;
  final Widget unSelected;
}

List<Destination> destinations = [
  Destination(
      selected: SizedBox(
          width: 55.w,
          height: 55.h,
          child: Image.asset(
            'assets/images/ic_bottom_home_select.png',
            fit: BoxFit.contain,
          )),
      unSelected: SizedBox(
          width: 55.w,
          height: 55.h,
          child: Image.asset('assets/images/ic_bottom_home_unselect.png'))),
  Destination(
      selected: SizedBox(
          width: 55.w,
          height: 55.h,
          child: Image.asset(
            'assets/images/ic_bottom_tv_show_select.png',
            fit: BoxFit.contain,
          )),
      unSelected: SizedBox(
          width: 55.w,
          height: 55.h,
          child: Image.asset('assets/images/ic_bottom_tv_show_unselect.png'))),
  Destination(
      selected: SizedBox(
          width: 65.w,
          height: 30.h,
          child: Image.asset(
            'assets/images/ic_htv.png',
            fit: BoxFit.contain,
          )),
      unSelected: SizedBox(
          width: 65.w,
          height: 30.h,
          child: SvgPicture.asset(
            'assets/images/svg/ic_htv_bottom_unselected.svg',
          ))),
  Destination(
      selected: SizedBox(
          width: 55.w,
          height: 55.h,
          child: Image.asset(
            'assets/images/ic_bottom_film_select.png',
            fit: BoxFit.contain,
          )),
      unSelected: SizedBox(
          width: 55.w,
          height: 55.h,
          child: Image.asset('assets/images/ic_bottom_film_unselect.png'))),
  Destination(
      selected: SizedBox(
          width: 55.w,
          height: 55.h,
          child: Image.asset(
            'assets/images/ic_bottom_news_select.png',
            fit: BoxFit.contain,
          )),
      unSelected: SizedBox(
          width: 55.w,
          height: 55.h,
          child: Image.asset('assets/images/ic_bottom_news_unselect.png'))),
];
