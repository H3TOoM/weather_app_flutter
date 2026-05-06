import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_city.dart';

class WeatherViewModel extends StateNotifier<AsyncValue<Weather>> {
  WeatherViewModel(this._getWeatherByCity) : super(const AsyncValue.loading()) {
    fetchWeather();
  }

  final GetWeatherByCity _getWeatherByCity;

  Future<void> fetchWeather([String city = AppConstants.defaultCity]) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _getWeatherByCity(city));
  }
}
