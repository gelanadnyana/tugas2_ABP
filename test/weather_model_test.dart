import 'package:flutter_test/flutter_test.dart';
import 'package:geoweather/models/weather.dart';

void main() {
  test('Weather.fromJson membaca data API dengan benar', () {
    final json = {
      'latitude': -8.65,
      'longitude': 115.21,
      'current': {
        'temperature_2m': 29.5,
        'relative_humidity_2m': 75,
        'apparent_temperature': 32.1,
        'weather_code': 1,
        'wind_speed_10m': 10.2,
      }
    };

    final weather = Weather.fromJson(json);

    expect(weather.temperature, 29.5);
    expect(weather.humidity, 75);
    expect(weather.condition, 'Cerah berawan');
    expect(weather.latitude, -8.65);
  });
}
