import 'package:flutter/material.dart';
import 'viewmodels/weather_view_model.dart';
import 'views/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GeoWeatherApp());
}

class GeoWeatherApp extends StatefulWidget {
  const GeoWeatherApp({super.key});

  @override
  State<GeoWeatherApp> createState() => _GeoWeatherAppState();
}

class _GeoWeatherAppState extends State<GeoWeatherApp> {
  late final WeatherViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = WeatherViewModel()..loadWeather();
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GeoWeather',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1769AA)),
        scaffoldBackgroundColor: const Color(0xFFF2F7FC),
      ),
      home: HomePage(viewModel: viewModel),
    );
  }
}
