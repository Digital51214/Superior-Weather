import 'package:flutter/material.dart';
import 'package:superior_weather/Widgets/AQI%20widget.dart';
import 'package:superior_weather/Widgets/CurrentWeatherWidget.dart';
import 'package:superior_weather/Widgets/ForecastsectionWidget.dart';
import 'package:superior_weather/Widgets/InfocardRow.dart';
import 'package:superior_weather/Widgets/Newscardwidget.dart';
import 'package:superior_weather/Widgets/Vudetailwidget.dart';
import 'package:superior_weather/Widgets/detailgridwidget.dart';
import 'package:superior_weather/Widgets/moonphareswidget.dart';
import 'package:superior_weather/Widgets/sunconditionwidget.dart';
import 'package:superior_weather/Widgets/topheaderwidget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedBottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final padding = MediaQuery.of(context).padding;

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: size.height,
          ),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/homebackground.png"),
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.045,
                vertical: size.height * 0.01,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.01),
                  const TopHeaderWidget(),
                  SizedBox(height: size.height * 0.018),
                  const CurrentWeatherWidget(),
                  SizedBox(height: size.height * 0.012),
                  const InfoCardsRow(),
                  SizedBox(height: size.height * 0.036),
                  const ForecastSectionWidget(),
                  SizedBox(height: size.height * 0.022),

                  Text(
                    "Details",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size.width * 0.05,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: size.height * 0.015),
                  const DetailsGridWidget(),
                  SizedBox(height: size.height * 0.022),

                  Text(
                    "Sun condition",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size.width * 0.05,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: size.height * 0.015),
                  const SunConditionWidget(),
                  SizedBox(height: size.height * 0.022),

                  Text(
                    "UV Details",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size.width * 0.05,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: size.height * 0.015),
                  const UvDetailsWidget(),
                  SizedBox(height: size.height * 0.022),

                  Text(
                    "Moon Phase",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size.width * 0.05,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: size.height * 0.015),
                  const MoonPhaseWidget(),
                  SizedBox(height: size.height * 0.022),

                  Text(
                    "AQI",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size.width * 0.05,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: size.height * 0.015),
                  const AqiWidget(),
                  SizedBox(height: size.height * 0.022),

                  Text(
                    "News",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size.width * 0.05,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: size.height * 0.015),
                  const NewsCardWidget(),

                  SizedBox(height: size.height * 0.03 + padding.bottom),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}