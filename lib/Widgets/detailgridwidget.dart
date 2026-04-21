import 'package:flutter/material.dart';

class DetailsGridWidget extends StatelessWidget {
  const DetailsGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Row(
          children: [
            Expanded(
              child: _DetailCard(
                icon: Icons.device_thermostat,
                value: "10°",
                label: "Fahrenheit",
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _DetailCard(
                icon: Icons.speed,
                value: "30.11 in",
                label: "Pressure",
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _DetailCard(
                icon: Icons.sunny,
                value: "0.2",
                label: "UV Index",
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _DetailCard(
                icon: Icons.water_drop,
                value: "48%",
                label: "Humidity",
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DetailCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _DetailCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.04,
        vertical: size.height * 0.018,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xff66ffb3), size: size.width * 0.07),
          SizedBox(width: size.width * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: size.width * 0.045,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: size.width * 0.032,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}