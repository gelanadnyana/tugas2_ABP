import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/weather.dart';
import '../repositories/weather_repository.dart';

class WeatherViewModel extends ChangeNotifier {
  final WeatherRepository repository;

  WeatherViewModel({WeatherRepository? repository})
      : repository = repository ?? WeatherRepository();

  Weather? weather;
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadWeather() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      weather = await repository.getWeatherForCurrentLocation();
    } on TimeoutException {
      errorMessage = 'Waktu permintaan habis. Periksa koneksi dan coba lagi.';
    } catch (error) {
      errorMessage = error.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
