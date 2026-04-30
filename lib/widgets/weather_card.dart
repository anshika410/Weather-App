import 'package:flutter/material.dart';

class WeatherCard extends StatelessWidget {
  final String time;
  final double temp;
  final String condition;

  const WeatherCard({
    required this.time,
    required this.temp,
    required this.condition,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.2),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(_getIcon(condition), color: Colors.white),
        title: Text(time, style: TextStyle(color: Colors.white)),
        subtitle: Text(condition, style: TextStyle(color: Colors.white70)),
        trailing: Text(
          "${temp.toStringAsFixed(1)}°C",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }

  IconData _getIcon(String condition) {
    final c = condition.toLowerCase();

    if (c.contains("clear")) return Icons.wb_sunny;
    if (c.contains("cloud")) return Icons.cloud;
    if (c.contains("rain")) return Icons.grain;
    if (c.contains("storm")) return Icons.flash_on;
    if (c.contains("snow")) return Icons.ac_unit;

    return Icons.wb_cloudy;
  }
}
