import 'package:dio/dio.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getWeatherByCity(String city);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  WeatherRemoteDataSourceImpl(this._dio, this._apiKey);

  final Dio _dio;
  final String _apiKey;

  @override
  Future<WeatherModel> getWeatherByCity(String city) async {
    if (_apiKey.isEmpty) {
      throw Exception(
        'Missing WeatherAPI key. Please configure the API key in app_constants.dart',
      );
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '${AppConstants.weatherApiBaseUrl}/current.json',
        queryParameters: <String, dynamic>{
          'q': city,
          'key': _apiKey,
          'aqi': 'no',
        },
      );

      final data = response.data;
      if (data == null) {
        throw Exception('Empty response from weather service.');
      }
      return WeatherModel.fromJson(data);
    } on DioException catch (error) {
      final message = error.response?.data is Map<String, dynamic>
          ? (error.response?.data['error']['message'] as String? ?? 'Unexpected weather API error.')
          : 'Unexpected weather API error.';
      throw Exception(message);
    }
  }
}
