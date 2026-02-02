import 'package:weather_flutter_app/Domain/entities/weather_forecast.dart';
import 'package:weather_flutter_app/presentation/repository/weather_repository.dart';

class GetForecastUseCase {
  final WeatherRepository repository;

  GetForecastUseCase(this.repository);

  Future<List<WeatherForecast>> call(String cityKey) {
    return repository.getForecast(cityKey);
  }
}

