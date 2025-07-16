import 'package:flutter/material.dart';

class GraphPainter extends CustomPainter {
  // Dummy data: 1 = green (positive), -1 = red (negative)
  final List<int> votes;

  GraphPainter({required this.votes});

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..strokeWidth = 1
          ..style = PaintingStyle.stroke
          ..color = Colors.grey.shade300;

    final double graphWidth = size.width;
    final double graphHeight = size.height;
    final double centerY = graphHeight / 2;
    final double spacing = 2;
    final double barWidth = 6;
    final double barHeight = 42;

    // Draw horizontal lines: +1, 0, -1
    for (var i = 0; i < 3; i++) {
      double y = i * graphHeight / 2;
      canvas.drawLine(Offset(0, y), Offset(graphWidth, y), paint);

      final labels = ['+1', '0', '-1'];
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
        ),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset(-25, y - tp.height / 2));
    }

    double startX = 30;
    for (int i = 0; i < votes.length; i++) {
      final value = votes[i];
      final barX = startX + i * (barWidth + spacing);

      if (value == 1) {
        final greenPaint = Paint()..color = Colors.greenAccent.shade100;
        canvas.drawRect(
          Rect.fromLTWH(barX, centerY - barHeight, barWidth, barHeight),
          greenPaint,
        );
      } else if (value == -1) {
        final redPaint = Paint()..color = Colors.redAccent.shade200;
        canvas.drawRect(
          Rect.fromLTWH(barX, centerY, barWidth, barHeight),
          redPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant GraphPainter oldDelegate) {
    return oldDelegate.votes != votes;
  }
}
