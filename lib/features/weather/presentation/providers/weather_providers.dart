import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/data/datasources/weather_remote_data_source.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/domain/repositories/weather_repository.dart';
import 'package:weather_app/features/weather/domain/usecases/get_weather_by_city.dart';
import 'package:weather_app/features/weather/presentation/viewmodels/weather_view_model.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
});

final apiKeyProvider = Provider<String>((ref) {
  return AppConstants.weatherApiKey;
});

final weatherRemoteDataSourceProvider = Provider<WeatherRemoteDataSource>((ref) {
  return WeatherRemoteDataSourceImpl(
    ref.watch(dioProvider),
    ref.watch(apiKeyProvider),
  );
});

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepositoryImpl(ref.watch(weatherRemoteDataSourceProvider));
});

final getWeatherByCityProvider = Provider<GetWeatherByCity>((ref) {
  return GetWeatherByCity(ref.watch(weatherRepositoryProvider));
});

final weatherViewModelProvider =
    StateNotifierProvider<WeatherViewModel, AsyncValue<Weather>>((ref) {
  return WeatherViewModel(ref.watch(getWeatherByCityProvider));
});
