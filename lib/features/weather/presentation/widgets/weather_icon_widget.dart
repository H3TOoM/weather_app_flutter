import 'package:flutter/material.dart';
import 'package:weather_app/core/constants/app_constants.dart';

class WeatherIconWidget extends StatelessWidget {
  const WeatherIconWidget({
    super.key,
    required this.iconCode,
    required this.isNight,
  });

  final String iconCode;
  final bool isNight;

  @override
  Widget build(BuildContext context) {
    final iconUrl = '${AppConstants.weatherIconBaseUrl}/$iconCode@2x.png';
    final glowColor = isNight ? const Color(0xFF81A1C1) : const Color(0xFFEBCB8B);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.92, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: glowColor.withValues(alpha: 0.24),
              blurRadius: 34,
              spreadRadius: 10,
            ),
          ],
        ),
        child: Image.network(
          iconUrl,
          width: 130,
          height: 130,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.cloud, size: 110),
        ),
      ),
    );
  }
}
