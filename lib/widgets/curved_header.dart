import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Curved bottom edge matching DigiLocker's Home and Issued Documents hero headers.
class CurvedBottomClipper extends CustomClipper<Path> {
  const CurvedBottomClipper({this.curveHeight = 36});

  final double curveHeight;

  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - curveHeight);
    path.quadraticBezierTo(
      size.width * 0.55,
      size.height + curveHeight * 0.55,
      size.width,
      size.height - curveHeight * 1.45,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CurvedBottomClipper oldClipper) =>
      oldClipper.curveHeight != curveHeight;
}

class DigiLockerHeaderBrand extends StatelessWidget {
  const DigiLockerHeaderBrand({
    super.key,
    this.dark = false,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          dark
              ? 'assets/logos/ashoka_emblem_sticky.png'
              : 'assets/logos/ashoka_emblem_white.png',
          height: 22,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 7),
        Image.asset(
          dark
              ? 'assets/logos/digilocker_icon_purple.png'
              : 'assets/logos/digilocker_icon_white.png',
          height: 20,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 7),
        Text(
          'DigiLocker',
          style: TextStyle(
            color: dark ? AppColors.primaryPurple : Colors.white,
            fontSize: 21,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

/// Decorative folder line-art shown on the right side of the Issued Documents header.
class IssuedHeaderFolderArt extends StatelessWidget {
  const IssuedHeaderFolderArt({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(155, 110),
      painter: _IssuedFolderPainter(),
    );
  }
}

class _IssuedFolderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = Colors.white.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeJoin = StrokeJoin.round;

    final fill = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..style = PaintingStyle.fill;

    // Back stacked folder sheet
    final sheet = RRect.fromRectAndRadius(
      Rect.fromLTWH(28, 10, size.width - 14, 72),
      const Radius.circular(6),
    );
    canvas.drawRRect(sheet, fill);
    canvas.drawRRect(sheet, stroke);

    // Document horizontal lines
    for (var i = 0; i < 3; i++) {
      final y = 26.0 + i * 11.0;
      canvas.drawLine(Offset(44, y), Offset(size.width - 10, y), stroke);
    }

    // Front folder outline
    final folder = Path()
      ..moveTo(10, 44)
      ..lineTo(10, size.height)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width, 52)
      ..lineTo(66, 52)
      ..lineTo(54, 44)
      ..close();
    canvas.drawPath(folder, fill);
    canvas.drawPath(folder, stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Decorative subtle background doodles on the Login screen header.
class LoginHeaderDoodlesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()
      ..color = Colors.white.withValues(alpha: 0.09)
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = Colors.white.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    // Top document card
    canvas.save();
    canvas.translate(size.width * 0.45, 22);
    canvas.rotate(0.22);
    final docRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(0, 0, 48, 62),
      const Radius.circular(6),
    );
    canvas.drawRRect(docRect, fill);
    canvas.drawRRect(docRect, stroke);
    for (var i = 0; i < 3; i++) {
      canvas.drawLine(
        Offset(10, 18.0 + i * 11),
        Offset(36, 18.0 + i * 11),
        stroke,
      );
    }
    canvas.restore();

    // Bottom-left folder
    canvas.save();
    canvas.translate(-8, size.height - 62);
    canvas.rotate(-0.12);
    final folder = RRect.fromRectAndRadius(
      const Rect.fromLTWH(0, 0, 86, 58),
      const Radius.circular(6),
    );
    canvas.drawRRect(folder, fill);
    canvas.drawRRect(folder, stroke);
    canvas.restore();

    // Bottom-right rotated paper
    canvas.save();
    canvas.translate(size.width - 78, size.height - 68);
    canvas.rotate(-0.34);
    final rightDoc = RRect.fromRectAndRadius(
      const Rect.fromLTWH(0, 0, 56, 70),
      const Radius.circular(6),
    );
    canvas.drawRRect(rightDoc, fill);
    canvas.drawRRect(rightDoc, stroke);
    for (var i = 0; i < 3; i++) {
      canvas.drawLine(
        Offset(10, 20.0 + i * 12),
        Offset(44, 20.0 + i * 12),
        stroke,
      );
    }
    canvas.restore();

    // Top-right faint cloud outline
    final cloudCenter = Offset(size.width - 42, 66);
    canvas.drawCircle(cloudCenter, 22, fill);
    canvas.drawCircle(cloudCenter + const Offset(-18, 8), 15, fill);
    canvas.drawCircle(cloudCenter + const Offset(18, 10), 14, fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
