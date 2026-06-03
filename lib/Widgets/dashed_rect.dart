import 'package:flutter/material.dart';
import 'dart:ui';

class DashedRectPainter extends CustomPainter {
  final double strokeWidth;
  final Color color;
  final Radius radius;
  final List<double> dashPattern; // نمط التقطيع [طول الخط، طول الفراغ]

  DashedRectPainter({
    this.strokeWidth = 1.5,
    this.color = Colors.black,
    this.radius = const Radius.circular(12),
    this.dashPattern = const <double>[6, 4],
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    // إنشاء مسار على شكل مستطيل بحواف دائرية
    Path path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        radius,
      ));

    // استدعاء دالة رسم المسار المتقطع
    canvas.drawPath(
      _dashPath(path, dashArray: _DashArray(dashPattern)),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;

  Path _dashPath(
      Path source, {
        required _DashArray dashArray,
      }) {
    final Path dest = Path();
    for (final PathMetric metric in source.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      while (distance < metric.length) {
        final double len = dashArray.next;
        if (draw) {
          dest.addPath(metric.extractPath(distance, distance + len), Offset.zero);
        }
        distance += len;
        draw = !draw;
      }
    }
    return dest;
  }
}


class _DashArray {
  final List<double> _array;
  int _index = 0;

  _DashArray(this._array);

  double get next {
    if (_index >= _array.length) {
      _index = 0;
    }
    return _array[_index++];
  }
}

class DashedRect extends StatelessWidget {
  final Color color;
  final double strokeWidth;
  final Widget child;
  final Radius radius;
  final List<double> dashPattern;

  const DashedRect({
    super.key,
    this.color = Colors.black,
    this.strokeWidth = 1.5,
    this.radius = const Radius.circular(12),
    this.dashPattern = const <double>[6, 4],
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        // الخلفية (الرسم)
        Positioned.fill(
          child: CustomPaint(
            painter: DashedRectPainter(
              color: color,
              strokeWidth: strokeWidth,
              radius: radius,
              dashPattern: dashPattern,
            ),
          ),
        ),
        // المحتوى الداخلي
        child,
      ],
    );
  }
}