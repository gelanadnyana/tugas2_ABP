class Weather {
  final double latitude;
  final double longitude;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final int weatherCode;

  const Weather({
    required this.latitude,
    required this.longitude,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current'];
    if (current is! Map<String, dynamic>) {
      throw const FormatException('Data cuaca tidak ditemukan.');
    }

    double numberValue(String key) {
      final value = current[key];
      if (value is num) return value.toDouble();
      throw FormatException('Data $key tidak valid.');
    }

    return Weather(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      temperature: numberValue('temperature_2m'),
      feelsLike: numberValue('apparent_temperature'),
      humidity: numberValue('relative_humidity_2m').round(),
      windSpeed: numberValue('wind_speed_10m'),
      weatherCode: (current['weather_code'] as num).toInt(),
    );
  }

  String get condition {
    if (weatherCode == 0) return 'Cerah';
    if ([1, 2].contains(weatherCode)) return 'Cerah berawan';
    if (weatherCode == 3) return 'Berawan';
    if ([45, 48].contains(weatherCode)) return 'Berkabut';
    if ([51, 53, 55, 56, 57].contains(weatherCode)) return 'Gerimis';
    if ([61, 63, 65, 66, 67, 80, 81, 82].contains(weatherCode)) return 'Hujan';
    if ([71, 73, 75, 77, 85, 86].contains(weatherCode)) return 'Salju';
    if ([95, 96, 99].contains(weatherCode)) return 'Badai petir';
    return 'Kondisi tidak diketahui';
  }

  String get weatherEmoji {
    if (weatherCode == 0) return '☀️';
    if ([1, 2].contains(weatherCode)) return '🌤️';
    if (weatherCode == 3) return '☁️';
    if ([45, 48].contains(weatherCode)) return '🌫️';
    if ([51, 53, 55, 56, 57].contains(weatherCode)) return '🌦️';
    if ([61, 63, 65, 66, 67, 80, 81, 82].contains(weatherCode)) return '🌧️';
    if ([95, 96, 99].contains(weatherCode)) return '⛈️';
    return '🌡️';
  }
}
