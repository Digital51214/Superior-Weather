import 'package:flutter/material.dart';
import '../Widgets/Background.dart';

class Livescreen extends StatefulWidget {
  const Livescreen({super.key});

  @override
  State<Livescreen> createState() => _LivescreenState();
}

class _LivescreenState extends State<Livescreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Background(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.055),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: h * 0.03),

                /// top row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "assets/images/logo.png",
                      width: w * 0.30,
                      fit: BoxFit.contain,
                    ),

                    Container(
                      margin: EdgeInsets.only(top: h * 0.008),
                      padding: EdgeInsets.symmetric(
                        horizontal: w * 0.04,
                        vertical: h * 0.003,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(w * 0.06),
                        border: Border.all(
                          color: const Color(0xFF9AF0C7),
                          width: w * 0.0035,
                        ),
                        color: Colors.transparent,
                      ),
                      child: Row(
                        children: [
                          Text(
                            "Live",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: w * 0.05,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(width: w * 0.025),
                          Container(
                            width: w * 0.028,
                            height: w * 0.028,
                            decoration: const BoxDecoration(
                              color: Color(0xFF9AF0C7),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: h * 0.045),

                /// live video card
                Container(
                  width: double.infinity,
                  height: h * 0.235,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(w * 0.03),
                    image: const DecorationImage(
                      image: AssetImage("assets/images/livescreenimage.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(w * 0.03),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.45),
                          Colors.transparent,
                          Colors.black.withOpacity(0.35),
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * 0.05,
                        vertical: h * 0.02,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// watching badge
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: w * 0.035,
                              vertical: h * 0.010,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.55),
                              borderRadius:
                              BorderRadius.circular(w * 0.03),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.remove_red_eye_outlined,
                                  color: const Color(0xFF8DECC1),
                                  size: w * 0.045,
                                ),
                                SizedBox(width: w * 0.014),
                                Text(
                                  "14.2K watching",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: w * 0.03,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Spacer(),

                          /// bottom controls
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.volume_up_rounded,
                                color: Colors.white,
                                size: w * 0.085,
                              ),
                              SizedBox(width: w * 0.025),

                              Expanded(
                                child: Row(
                                  children: [
                                    Container(
                                      width: w * 0.22,
                                      height: h * 0.005,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF2FE6E6),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                    ),
                                    Container(
                                      width: w * 0.09,
                                      height: h * 0.005,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.35),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(width: w * 0.03),

                              Text(
                                "HD 1080p",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.85),
                                  fontSize: w * 0.042,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),

                              SizedBox(width: w * 0.04),

                              Icon(
                                Icons.fullscreen,
                                color: Colors.white,
                                size: w * 0.075,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: h * 0.02),

                /// empty space exactly like design
                Expanded(
                  child: Container(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}