import 'package:weather_flutter_app/Domain/entities/weather.dart';
import 'package:weather_flutter_app/Domain/entities/weather_forecast.dart';

abstract class WeatherRepository {
  Future<List<Weather>> searchCities(String query);
  Future<List<WeatherForecast>> getForecast(String cityKey);
}

