import 'package:flutter/material.dart';

import '../Widgets/Background.dart';
class Radarscreen extends StatefulWidget {
  const Radarscreen({super.key});

  @override
  State<Radarscreen> createState() => _RadarscreenState();
}

class _RadarscreenState extends State<Radarscreen> {
  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(child: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/images/mapimage.png"),
          fit: BoxFit.cover),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.055),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.03),
              Image.asset(
                "assets/images/logo.png",
                width: size.width * 0.30,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      )),
    );
  }
}
