import 'package:flutter/material.dart';
import 'package:superior_weather/Widgets/Background.dart';
class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.of(context).size;
    return Scaffold(
      body: Background(child: SafeArea(child: Center(
        child: Text("HomeScreen"),
      ))),
    );
  }
}
