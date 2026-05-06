import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/presentation/providers/weather_providers.dart';
import 'package:weather_app/features/weather/presentation/widgets/weather_icon_widget.dart';
import 'package:weather_app/features/weather/presentation/widgets/weather_metric_tile.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherState = ref.watch(weatherViewModelProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
          child: weatherState.when(
            data: (weather) => _WeatherLoadedView(weather: weather),
            loading: () => const _WeatherLoadingView(),
            error: (error, _) => _WeatherErrorView(
              message: error.toString().replaceFirst('Exception: ', ''),
              onRetry: () => ref
                  .read(weatherViewModelProvider.notifier)
                  .fetchWeather(AppConstants.defaultCity),
            ),
          ),
        ),
      ),
    );
  }
}

class _WeatherLoadedView extends StatelessWidget {
  const _WeatherLoadedView({required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('EEEE, d MMM • hh:mm a');
    final sunsetFormat = DateFormat('hh:mm a');
    final greeting = weather.isNight ? 'Good Night' : 'Good Day';

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 550),
      switchInCurve: Curves.easeOut,
      child: Column(
        key: ValueKey(weather.dateTime.toIso8601String()),
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(flex: 1),
          Text(
            weather.cityName,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            dateFormat.format(weather.dateTime),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
          ),
          const SizedBox(height: 34),
          WeatherIconWidget(
            iconCode: weather.iconCode,
            isNight: weather.isNight,
          ),
          const SizedBox(height: 24),
          Text(
            '${weather.temperature.round()}°C',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  height: 1,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '$greeting • ${_capitalize(weather.description)}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const Spacer(flex: 2),
          Row(
            children: [
              WeatherMetricTile(
                label: 'Sunset',
                value: sunsetFormat.format(weather.sunset),
                icon: Icons.wb_twilight,
              ),
              const SizedBox(width: 12),
              WeatherMetricTile(
                label: 'Wind',
                value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                icon: Icons.air,
              ),
              const SizedBox(width: 12),
              WeatherMetricTile(
                label: 'Feels Like',
                value: '${weather.feelsLike.round()}°C',
                icon: Icons.thermostat,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeatherLoadingView extends StatelessWidget {
  const _WeatherLoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(strokeWidth: 2.2),
    );
  }
}

class _WeatherErrorView extends StatelessWidget {
  const _WeatherErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 52, color: Colors.redAccent),
          const SizedBox(height: 14),
          Text(
            'Unable to fetch weather',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Try Again'),
          ),
        ],
      ),
    );
  }
}

String _capitalize(String value) {
  if (value.isEmpty) {
    return value;
  }
  return value[0].toUpperCase() + value.substring(1);
}
