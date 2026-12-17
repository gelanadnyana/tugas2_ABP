
import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../viewmodels/weather_view_model.dart';

class HomePage extends StatelessWidget {
  final WeatherViewModel viewModel;

  const HomePage({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'GeoWeather',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (context, _) {
          if (viewModel.isLoading && viewModel.weather == null) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (viewModel.errorMessage != null &&
              viewModel.weather == null) {
            return _ErrorView(
              message: viewModel.errorMessage!,
              onRetry: viewModel.loadWeather,
            );
          }

          final weather = viewModel.weather;

          if (weather == null) {
            return _ErrorView(
              message: 'Data cuaca belum tersedia.',
              onRetry: viewModel.loadWeather,
            );
          }

          return _WeatherContent(
            weather: weather,
            isRefreshing: viewModel.isLoading,
            onRefresh: viewModel.loadWeather,
          );
        },
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  final Weather weather;
  final bool isRefreshing;
  final Future<void> Function() onRefresh;

  const _WeatherContent({
    required this.weather,
    required this.isRefreshing,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'CUACA DI LOKASI ANDA',
            textAlign: TextAlign.center,
            style: TextStyle(
              letterSpacing: 1.4,
              color: Colors.blueGrey,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF1769AA),
                  Color(0xFF43A5D9),
                ],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              children: [
                Text(
                  weather.weatherEmoji,
                  style: const TextStyle(fontSize: 64),
                ),
                Text(
                  '${weather.temperature.toStringAsFixed(1)}°C',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 54,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  weather.condition,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Terasa seperti ${weather.feelsLike.toStringAsFixed(1)}°C',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Informasi Cuaca',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _InfoCard(
                  icon: Icons.water_drop,
                  title: 'Kelembapan',
                  value: '${weather.humidity}%',
                  color: Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoCard(
                  icon: Icons.air,
                  title: 'Kecepatan angin',
                  value: '${weather.windSpeed.toStringAsFixed(1)} km/j',
                  color: Colors.teal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.my_location, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'Koordinat GPS',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Latitude: ${weather.latitude.toStringAsFixed(5)}',
                  ),
                  Text(
                    'Longitude: ${weather.longitude.toStringAsFixed(5)}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: isRefreshing ? null : onRefresh,
            icon: const Icon(Icons.refresh),
            label: Text(
              isRefreshing ? 'Memuat...' : 'Perbarui Cuaca',
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Sumber data: Open-Meteo API',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.blueGrey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 12,
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.blueGrey,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final Future<void> Function() onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off,
              size: 64,
              color: Colors.blueGrey,
            ),
            const SizedBox(height: 16),
            const Text(
              'Tidak dapat memuat cuaca',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }
}
