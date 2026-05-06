import 'package:weather_app/features/weather/domain/entities/weather.dart';

class WeatherModel extends Weather {
  WeatherModel({
    required super.cityName,
    required super.temperature,
    required super.feelsLike,
    required super.condition,
    required super.description,
    required super.iconCode,
    required super.windSpeed,
    required super.humidity,
    required super.sunset,
    required super.dateTime,
    required super.isNight,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final location = json['location'] as Map<String, dynamic>;
    final current = json['current'] as Map<String, dynamic>;
    final condition = current['condition'] as Map<String, dynamic>;
    final dt = DateTime.parse(location['localtime'] as String);
    final isDay = (current['is_day'] as int) == 0;

    return WeatherModel(
      cityName: location['name'] as String,
      temperature: (current['temp_c'] as num).toDouble(),
      feelsLike: (current['feelslike_c'] as num).toDouble(),
      condition: condition['text'] as String,
      description: condition['text'] as String,
      iconCode: condition['icon'] as String,
      windSpeed: (current['wind_kph'] as num).toDouble(),
      humidity: (current['humidity'] as num).toInt(),
      sunset: dt, // WeatherAPI doesn't provide sunset time in current.json
      dateTime: dt,
      isNight: isDay,
    );
  }
}
