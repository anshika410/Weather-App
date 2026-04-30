const String apiKey = "242a203cce70995488047a7b1b755167";

class WeatherAssets {
  static const String sunny = "assets/images/sunny.jpg";
  static const String rainy = "assets/images/rainy.jpg";
  static const String cloudy = "assets/images/cloudy.jpg";
  static const String cold = "assets/images/cold.jpg";
  static const String stormy = "assets/images/storm.jpeg";
  static const String defaultBg = "assets/images/default.png";
}

String getWeatherImage(String condition) {
  final c = condition.toLowerCase();

  if (c.contains("clear")) {
    return WeatherAssets.sunny;
  } else if (c.contains("cloud")) {
    return WeatherAssets.cloudy;
  } else if (c.contains("rain") || c.contains("drizzle")) {
    return WeatherAssets.rainy;
  } else if (c.contains("thunder") || c.contains("storm")) {
    return WeatherAssets.stormy;
  } else if (c.contains("snow") || c.contains("cold")) {
    return WeatherAssets.cold;
  } else {
    return WeatherAssets.defaultBg;
  }
}
