import 'dart:math';
import 'package:flutter/material.dart';

class CurrentWeatherWidget extends StatelessWidget {
  const CurrentWeatherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double circleSize = size.width * 0.88;

    return Center(
      child: SizedBox(
        width: circleSize,
        height: circleSize,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Glassmorphism Circle Background
            Container(
              width: circleSize,
              height: circleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.13),
                border: Border.all(
                  color: Colors.white.withOpacity(0.25),
                  width: 1.5,
                ),
              ),
            ),

            // Arc painter (sunrise/sunset arc)
            CustomPaint(
              size: Size(circleSize, circleSize),
              painter: _ArcPainter(),
            ),

            // Sunrise left
            Positioned(
              left: size.width * 0.025,
              top: circleSize * 0.42,
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/image1.png',
                    width: size.width * 0.075,
                    height: size.width * 0.075,
                  ),
                  SizedBox(height: size.height * 0.001),
                  Text(
                    '6:48 AM',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size.width * 0.02,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Sunset right
            Positioned(
              right: size.width * 0.025,
              top: circleSize * 0.42,
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/image1.png',
                    width: size.width * 0.075,
                    height: size.width * 0.075,
                  ),
                  SizedBox(height: size.height * 0.001),
                  Text(
                    '5:34 PM',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size.width * 0.02,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Main content column
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: size.height * 0.02),

                // Currently label
                Text(
                  'Currently',
                  style: TextStyle(
                    color: const Color(0xFFFFEB3B),
                    fontSize: size.width * 0.03,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: size.height * 0.005),

                // Temperature
                Text(
                  '30°F',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: size.width * 0.085,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),

                SizedBox(height: size.height * 0.005),

                // Weather icon
                Stack(
                  children:[ Image.asset(
                    'assets/images/cloudimage.png',
                    width: size.width * 0.25,
                    height: size.width * 0.25,
                    fit: BoxFit.contain,
                  ),
                    Positioned(
                      top: size.height*0.1,
                      left: size.height*0.015,
                      child: Text("Snow Storm",style: TextStyle(
                        fontSize: 10,
                        color: Colors.white,
                      ),),
                    )]
                ),

                SizedBox(height: size.height * 0.0075),
                // Wind/rain info pill
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.03,
                    vertical: size.height * 0.005,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.45),
                    borderRadius: BorderRadius.circular(size.width * 0.02),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image(image: AssetImage("assets/images/image2.png"),height: size.width*0.03,width: size.width*0.03,),
                      SizedBox(width: size.width * 0.007),
                      Text(
                        'SE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: size.width * 0.025,
                        ),
                      ),
                      SizedBox(width: size.width * 0.037),
                      Icon(Icons.air,
                          color: Colors.white70, size: size.width * 0.03),
                      SizedBox(width: size.width * 0.007),
                      Text(
                        '9.25mph',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: size.width * 0.028,
                        ),
                      ),
                      SizedBox(width: size.width * 0.037),
                      Image(image: AssetImage("assets/images/image3.png"),height: size.width*0.03,width: size.width*0.03,),
                      SizedBox(width: size.width * 0.007),
                      Text(
                        '0%',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: size.width * 0.028,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: size.height * 0.009),

                // Low / High
                Text(
                  "Today's Low 30°  ::  Today's High 36°",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: size.width * 0.03,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: size.height * 0.005),

                // Date
                Text(
                  'Wednesday, Feb 18, 2026',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: size.width * 0.031,
                  ),
                ),

                SizedBox(height: size.height * 0.005),

                // Time
                Text(
                  '11:03 AM',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: size.width * 0.07,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Arc painter for sunrise to sunset arc
class _ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;

    final bgPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = Colors.yellow
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Full arc background (grey) from 200° to 340°
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      _degToRad(190),
      _degToRad(160),
      false,
      bgPaint,
    );

    // Active portion (white) — sun position marker
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      _degToRad(190),
      _degToRad(15),
      false,
      activePaint,
    );

    // Sun dot on arc
    final sunAngle = _degToRad(205);
    final sunX = center.dx + radius * cos(sunAngle);
    final sunY = center.dy + radius * sin(sunAngle);

    final textPainter = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(Icons.wb_sunny.codePoint),
        style: TextStyle(
          fontSize: 18, // size adjust kar sakte ho
          fontFamily: Icons.wb_sunny.fontFamily,
          color: Colors.yellow,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    textPainter.paint(
      canvas,
      Offset(sunX - 9, sunY - 9), // center align ke liye adjust
    );
  }

  double _degToRad(double deg) => deg * pi / 180;

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}