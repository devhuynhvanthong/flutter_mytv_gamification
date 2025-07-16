import 'dart:developer';

import 'package:b2c_mytv_gamification_flutter/common_widget/loading/loading_widget.dart';
import 'package:flutter/material.dart';

import '../../repositorys/data/app_assets.dart';

class ImageNetwork extends StatefulWidget {
  const ImageNetwork(this.url,
      {this.padding = const EdgeInsets.all(0),
      super.key,
      this.fit = BoxFit.cover,
      this.direction = Axis.horizontal,
      this.radius,
      this.width,
      this.height,
      this.border,
      this.isShimmer,
      this.loadingColor});

  final String? url;
  final EdgeInsets padding;
  final BoxFit? fit;
  final Axis? direction;
  final BorderRadius? radius;
  final double? width;
  final double? height;
  final Border? border;
  final bool? isShimmer;
  final Color? loadingColor;

  @override
  State<StatefulWidget> createState() {
    return _ImageNetworkState();
  }
}

class _ImageNetworkState extends State<ImageNetwork>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    final url = widget.url;
    if (url == null || url.isEmpty) {
      if (widget.direction == Axis.horizontal) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: widget.radius ?? BorderRadius.zero,
            border: widget.border,
          ),
          child: ClipRRect(
            borderRadius: widget.radius ?? BorderRadius.zero,
            child: Image.asset(AppAssets.imgErrorHorizontalDefault,
                width: double.infinity,
                height: double.infinity,
                fit: widget.fit),
          ),
        );
      } else {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: widget.radius ?? BorderRadius.zero,
            border: widget.border,
          ),
          child: ClipRRect(
            borderRadius: widget.radius ?? BorderRadius.zero,
            child: Image.asset(AppAssets.imgErrorVerticalDefault,
                width: double.infinity,
                height: double.infinity,
                fit: widget.fit),
          ),
        );
      }
    }

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: widget.radius ?? BorderRadius.zero,
        border: widget.border,
      ),
      child: ClipRRect(
        borderRadius: widget.radius ?? BorderRadius.zero,
        child: Image.network(Uri.encodeFull(url),
            fit: widget.fit, width: double.infinity, height: double.infinity,
            errorBuilder: (context, error, stackTrace) {
          log("---Error ImageNetwork: $url \n${error.toString()}");
          if (widget.direction == Axis.horizontal) {
            return Image.asset(AppAssets.imgErrorHorizontalDefault,
                width: double.infinity,
                height: double.infinity,
                fit: widget.fit);
          } else {
            return Image.asset(AppAssets.imgErrorVerticalDefault,
                fit: widget.fit,
                width: double.infinity,
                height: double.infinity);
          }
        }, loadingBuilder: (BuildContext context, Widget child,
                ImageChunkEvent? loadingProgress) {
          if (loadingProgress == null) {
            return Padding(padding: widget.padding, child: child);
          } else {
            return Visibility(
              visible: widget.isShimmer ?? true,
              child: LoadingProgressIndicator(
                  isBackground: false, loadingColor: widget.loadingColor),
            );
          }
        }),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
