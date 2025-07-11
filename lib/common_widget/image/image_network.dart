import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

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
      this.border});

  final String? url;
  final EdgeInsets padding;
  final BoxFit? fit;
  final Axis? direction;
  final BorderRadius? radius;
  final double? width;
  final double? height;
  final Border? border;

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
            return Shimmer.fromColors(
                baseColor: Colors.grey.shade800,
                highlightColor: Colors.grey.shade700,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.white,
                ));
          }
        }),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
