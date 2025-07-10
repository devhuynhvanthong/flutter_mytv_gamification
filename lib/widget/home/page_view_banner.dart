import 'dart:async';

import 'package:b2c_app_htv_phone_flutter/repositorys/model/content/content_item.dart';
import 'package:b2c_app_htv_phone_flutter/widget/home/item_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PageViewBanner extends StatefulWidget {
  const PageViewBanner({super.key, required this.listItem, required this.onItemClick});

  final List<ContentItem> listItem; // List<ContentModel>
  final ValueChanged<ContentItem> onItemClick;

  @override
  State<PageViewBanner> createState() => _PageViewBannerState();
}

class _PageViewBannerState extends State<PageViewBanner> {
  final PageController _pageController = PageController(viewportFraction: 1.0);
  Timer? _autoScrollTimer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_currentPage < widget.listItem.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0; // Loop back to the first item
      }

      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  void _stopAutoScroll() {
    _autoScrollTimer?.cancel();
  }

  void _restartAutoScroll() {
    _stopAutoScroll();
    _startAutoScroll();
  }

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final bannerHeight = screenWidth / 1.77;
    return SizedBox(
        height: bannerHeight,
        child: Stack(children: [
          PageView.builder(
              controller: _pageController,
              itemCount: widget.listItem.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final item = widget.listItem[index];
                return GestureDetector(
                  onTap: () => widget.onItemClick.call(item),
                  child: ItemBanner(
                      imageUrl: item.imageUrl ?? "", contentName: item.name ?? ""),
                );
              }),
          Positioned(
            bottom: 8,
            right: 14,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.listItem.length,
                    (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage == index ? Colors.white : Colors.grey,
                  ),
                ),
              ),
            ),
          )
        ]) // Use BoxFit.cover to fill the space
    );
  }
}