

import 'package:weather_flutter_app/Domain/entities/weather.dart';
import 'package:weather_flutter_app/presentation/repository/weather_repository.dart';

class SearchCitiesUseCase {
  final WeatherRepository repository;

  SearchCitiesUseCase(this.repository);

  Future<List<Weather>> call(String query) {
    return repository.searchCities(query);
  }
}
