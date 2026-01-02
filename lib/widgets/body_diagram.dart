import 'package:flutter/material.dart';
import '../models/body_part.dart';

class BodyDiagram extends StatelessWidget {
  final bool isFront;
  final List<BodyPart> bodyParts;
  final bool isAdult;

  const BodyDiagram({
    super.key,
    required this.isFront,
    required this.bodyParts,
    required this.isAdult,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: CustomPaint(
          size: const Size(200, 300),
          painter: BodyPainter(
            isFront: isFront,
            bodyParts: bodyParts,
            isAdult: isAdult,
          ),
        ),
      ),
    );
  }
}

class BodyPainter extends CustomPainter {
  final bool isFront;
  final List<BodyPart> bodyParts;
  final bool isAdult;

  BodyPainter({
    required this.isFront,
    required this.bodyParts,
    required this.isAdult,
  });

  bool _isPartSelected(String id) {
    return bodyParts.any((part) => part.id == id && part.isSelected);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = Colors.grey.shade700
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final selectedColor = Colors.red.shade400;
    final normalColor = Colors.blue.shade100;

    final centerX = size.width / 2;

    // Kepala
    final headColor = _isPartSelected('head_neck') ? selectedColor : normalColor;
    paint.color = headColor;
    canvas.drawCircle(
      Offset(centerX, 25),
      22,
      paint,
    );
    canvas.drawCircle(
      Offset(centerX, 25),
      22,
      strokePaint,
    );

    // Leher
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(centerX, 55),
        width: 20,
        height: 15,
      ),
      paint,
    );
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(centerX, 55),
        width: 20,
        height: 15,
      ),
      strokePaint,
    );

    // Badan
    final torsoId = isFront ? 'front_torso' : 'back_torso';
    final torsoColor = _isPartSelected(torsoId) ? selectedColor : normalColor;
    paint.color = torsoColor;
    
    final torsoPath = Path();
    torsoPath.moveTo(centerX - 45, 62);
    torsoPath.lineTo(centerX + 45, 62);
    torsoPath.lineTo(centerX + 40, 150);
    torsoPath.lineTo(centerX - 40, 150);
    torsoPath.close();
    
    canvas.drawPath(torsoPath, paint);
    canvas.drawPath(torsoPath, strokePaint);

    // Lengan Kanan (dari perspektif tubuh)
    final rightArmColor = _isPartSelected('right_arm') ? selectedColor : normalColor;
    paint.color = rightArmColor;
    
    final rightArmPath = Path();
    rightArmPath.moveTo(centerX - 45, 65);
    rightArmPath.lineTo(centerX - 55, 65);
    rightArmPath.lineTo(centerX - 70, 140);
    rightArmPath.lineTo(centerX - 55, 145);
    rightArmPath.lineTo(centerX - 45, 90);
    rightArmPath.close();
    
    canvas.drawPath(rightArmPath, paint);
    canvas.drawPath(rightArmPath, strokePaint);

    // Lengan Kiri
    final leftArmColor = _isPartSelected('left_arm') ? selectedColor : normalColor;
    paint.color = leftArmColor;
    
    final leftArmPath = Path();
    leftArmPath.moveTo(centerX + 45, 65);
    leftArmPath.lineTo(centerX + 55, 65);
    leftArmPath.lineTo(centerX + 70, 140);
    leftArmPath.lineTo(centerX + 55, 145);
    leftArmPath.lineTo(centerX + 45, 90);
    leftArmPath.close();
    
    canvas.drawPath(leftArmPath, paint);
    canvas.drawPath(leftArmPath, strokePaint);

    // Genital (hanya tampak depan)
    if (isFront) {
      final genitalColor = _isPartSelected('genital') ? selectedColor : normalColor;
      paint.color = genitalColor;
      canvas.drawCircle(
        Offset(centerX, 160),
        8,
        paint,
      );
      canvas.drawCircle(
        Offset(centerX, 160),
        8,
        strokePaint,
      );
    }

    // Kaki Kanan
    final rightLegColor = _isPartSelected('right_leg') ? selectedColor : normalColor;
    paint.color = rightLegColor;
    
    final rightLegPath = Path();
    rightLegPath.moveTo(centerX - 35, 155);
    rightLegPath.lineTo(centerX - 5, 155);
    rightLegPath.lineTo(centerX - 10, 290);
    rightLegPath.lineTo(centerX - 30, 290);
    rightLegPath.close();
    
    canvas.drawPath(rightLegPath, paint);
    canvas.drawPath(rightLegPath, strokePaint);

    // Kaki Kiri
    final leftLegColor = _isPartSelected('left_leg') ? selectedColor : normalColor;
    paint.color = leftLegColor;
    
    final leftLegPath = Path();
    leftLegPath.moveTo(centerX + 5, 155);
    leftLegPath.lineTo(centerX + 35, 155);
    leftLegPath.lineTo(centerX + 30, 290);
    leftLegPath.lineTo(centerX + 10, 290);
    leftLegPath.close();
    
    canvas.drawPath(leftLegPath, paint);
    canvas.drawPath(leftLegPath, strokePaint);

    // Label
    _drawLabel(canvas, isFront ? 'DEPAN' : 'BELAKANG', Offset(centerX, size.height - 5));
  }

  void _drawLabel(Canvas canvas, String text, Offset position) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.grey.shade600,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(position.dx - textPainter.width / 2, position.dy - textPainter.height),
    );
  }

  @override
  bool shouldRepaint(covariant BodyPainter oldDelegate) {
    return true;
  }
}
