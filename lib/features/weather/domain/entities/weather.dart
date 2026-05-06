class Weather {
  Weather({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.windSpeed,
    required this.humidity,
    required this.sunset,
    required this.dateTime,
    required this.isNight,
  });

  final String cityName;
  final double temperature;
  final double feelsLike;
  final String condition;
  final String description;
  final String iconCode;
  final double windSpeed;
  final int humidity;
  final DateTime sunset;
  final DateTime dateTime;
  final bool isNight;
}
