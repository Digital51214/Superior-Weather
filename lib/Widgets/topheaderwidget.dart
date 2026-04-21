import 'package:flutter/material.dart';

class TopHeaderWidget extends StatelessWidget {
  const TopHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image(image: AssetImage("assets/images/logo.png"),width: size.width*0.30,fit: BoxFit.contain,),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              color: Colors.white,
              size: size.width * 0.045,
            ),
            SizedBox(width: size.width * 0.01),
            Text(
              "Brooklyn NY, USA",
              style: TextStyle(
                color: Colors.white,
                fontSize: size.width * 0.038,
                fontWeight: FontWeight.w500,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.white,
              size: size.width * 0.05,
            ),
          ],
        ),
      ],
    );
  }
}