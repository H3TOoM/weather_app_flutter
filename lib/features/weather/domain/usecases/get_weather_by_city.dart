import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/domain/repositories/weather_repository.dart';

class GetWeatherByCity {
  GetWeatherByCity(this._repository);

  final WeatherRepository _repository;

  Future<Weather> call(String city) {
    return _repository.getWeatherByCity(city);
  }
}
