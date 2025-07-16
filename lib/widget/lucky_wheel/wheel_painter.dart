import 'dart:math' hide log;
import 'dart:ui' as ui show Image;

import 'package:b2c_mytv_gamification_flutter/repositorys/model/ctkm_present_map/ctkm_present_map.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:flutter/material.dart';

class WheelPainter extends CustomPainter {
  final List<CtkmPresentMap> rewards;
  final List<ui.Image> images;
  final int selectedIndex;

  WheelPainter(
      {required this.rewards,
      required this.selectedIndex,
      required this.images});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final radius = size.width / 2;
    final double anglePerSection = 2 * pi / rewards.length;

    for (int i = 0; i < rewards.length; i++) {
      final startAngle = i * anglePerSection - pi / 2 - (anglePerSection / 2);
      if (rewards[i].isSpecial()) {
        paint.color = AppColor.luckyWheelItemSpecial;
      } else {
        paint.color =
            i.isEven ? AppColor.luckyWheelItem1 : AppColor.luckyWheelItem2;
      }

      canvas.drawArc(
        Rect.fromCircle(center: Offset(radius, radius), radius: radius),
        startAngle,
        anglePerSection,
        true,
        paint,
      );

      final ui.Image image = images[i];
      final angle = startAngle + anglePerSection / 2;

      final imageCenterX = radius + cos(angle) * radius * 0.7;
      final imageCenterY = radius + sin(angle) * radius * 0.7;

      double aspectRatio = image.width / image.height;
      final imageHeight = radius * 0.2;
      final double imageWidth = imageHeight * aspectRatio;

      canvas.save();
      canvas.translate(imageCenterX, imageCenterY);
      canvas.rotate(angle);
      final shadowPaint = Paint()
        ..color = Colors.black.withValues(alpha: 0.05)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4);

      final shadowRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          -imageWidth / 2,
          -imageHeight / 2,
          imageWidth,
          imageHeight,
        ),
        Radius.circular(4),
      );

      canvas.drawRRect(shadowRect, shadowPaint);

      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        Rect.fromLTWH(
          -imageWidth / 2,
          -imageHeight / 2,
          imageWidth,
          imageHeight,
        ),
        Paint(),
      );

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
