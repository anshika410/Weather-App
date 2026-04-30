import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../widgets/temp_graph.dart';
import '../widgets/weather_card.dart';
import '../utils/constants.dart';

class WeatherScreen extends StatefulWidget {
  final String city;

  const WeatherScreen({required this.city});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late Future weatherData;

  @override
  void initState() {
    super.initState();
    weatherData = WeatherService(apiKey).fetchWeather(widget.city);
  }

  String formatTime(String dateTime) {
    final dt = DateTime.parse(dateTime);
    return "${dt.hour}:00";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: weatherData,
        builder: (context, snapshot) {
          // 🔄 Loading State
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ Error State
          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error loading weather",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          // ⚠️ No Data
          if (!snapshot.hasData) {
            return const Center(child: Text("No Data Found"));
          }

          final data = snapshot.data;
          final list = data['list'];

          // 🌡️ Temperature List for Graph
          List<double> temps = list
              .take(8)
              .map<double>((item) => (item['main']['temp'] as num).toDouble())
              .toList();

          // 🌤️ Condition for background
          String condition = list[0]['weather'][0]['description'];

          return Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(getWeatherImage(condition)),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              color: Colors.black.withOpacity(0.35),
              child: SafeArea(
                child: Column(
                  children: [
                    // 🔙 Back Button
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),

                    // 📍 City Name
                    Text(
                      widget.city.toUpperCase(),
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // 🌡️ Current Temp
                    Text(
                      "${temps[0].toStringAsFixed(1)}°C",
                      style: TextStyle(
                        fontSize: 48,
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // 📊 Graph
                    SizedBox(height: 200, child: TempGraph(temps)),

                    const SizedBox(height: 10),

                    // 🕒 Hourly Forecast List
                    Expanded(
                      child: ListView.builder(
                        itemCount: 8,
                        itemBuilder: (context, i) {
                          return WeatherCard(
                            time: formatTime(list[i]['dt_txt']),
                            temp: list[i]['main']['temp'].toDouble(),
                            condition: list[i]['weather'][0]['description'],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
