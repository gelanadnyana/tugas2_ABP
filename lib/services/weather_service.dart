import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  final http.Client client;

  WeatherService({http.Client? client}) : client = client ?? http.Client();

  Future<Weather> fetchWeather({
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m',
      'timezone': 'auto',
    });

    final response = await client.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Format respons API tidak sesuai.');
      }
      return Weather.fromJson(decoded);
    }

    if (response.statusCode >= 400 && response.statusCode < 500) {
      throw Exception('Permintaan API ditolak (${response.statusCode}).');
    }
    if (response.statusCode >= 500) {
      throw Exception('Server cuaca sedang bermasalah. Coba lagi nanti.');
    }
    throw Exception('Gagal mengambil data cuaca (${response.statusCode}).');
  }

  void close() => client.close();
}
