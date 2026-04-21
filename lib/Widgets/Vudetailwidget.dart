import 'package:flutter/material.dart';

class UvDetailsWidget extends StatelessWidget {
  const UvDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(size.width * 0.04),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Low",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: size.width * 0.04,
            ),
          ),
          SizedBox(height: size.height * 0.005),
          Text(
            "07:33 - Thu, Feb 19",
            style: TextStyle(
              color: Colors.white70,
              fontSize: size.width * 0.03,
            ),
          ),
          SizedBox(height: size.height * 0.02),
          Container(
            height: size.height * 0.14,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xff93a9a9),
              borderRadius: BorderRadius.circular(18),
            ),
            child: CustomPaint(
              painter: _UvGraphPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _UvGraphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color = const Color(0xff66ffb3)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(size.width * 0.05, size.height * 0.75);
    path.quadraticBezierTo(
        size.width * 0.15, size.height * 0.55, size.width * 0.25, size.height * 0.65);
    path.quadraticBezierTo(
        size.width * 0.35, size.height * 0.45, size.width * 0.48, size.height * 0.58);
    path.quadraticBezierTo(
        size.width * 0.60, size.height * 0.68, size.width * 0.75, size.height * 0.72);
    path.quadraticBezierTo(
        size.width * 0.88, size.height * 0.75, size.width * 0.95, size.height * 0.78);

    canvas.drawPath(path, paintLine);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}