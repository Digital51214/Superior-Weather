import 'dart:async';
import 'package:flutter/material.dart';
import 'package:superior_weather/Onboarding_screen.dart';
import 'package:superior_weather/Widgets/Background.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  Timer(Duration(seconds: 3),(){
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>OnboardingScreen()),
        (Route<dynamic>route)=>false);
  });}
  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.of(context).size;
    return Scaffold(
      body: Background(
        child: SafeArea(child:
        Center(
          child: Stack(
            children: [
              Image(image: AssetImage("assets/images/SplashContainer.png"),
              height: size.height*0.4,
              width: double.infinity,),
              Positioned(
                left: size.width*0.15,
                top: size.width*0.28,
                child: Image(image: AssetImage("assets/images/logo.png"),height: size.height*0.13,
                width: size.width*0.7,),
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
