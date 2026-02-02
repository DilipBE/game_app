import 'package:weather_flutter_app/Domain/entities/weather.dart';
import 'package:weather_flutter_app/Domain/entities/weather_forecast.dart';
import 'package:weather_flutter_app/data/datasource/weather_data_source.dart';
import 'package:weather_flutter_app/presentation/repository/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;

  WeatherRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Weather>> searchCities(String query) async {
    try {
      final models = await remoteDataSource.fetchCities(query);
      return models;
    } catch (e) {
      throw Exception('Failed to search cities');
    }
  }

  @override
  Future<List<WeatherForecast>> getForecast(String locationKey) async {
    final models = await remoteDataSource.fetchForecast(locationKey);
    return models
        .map(
          (e) => WeatherForecast(
        date: e.date.substring(0, 10),
        minTemp: e.minTemp,
        maxTemp: e.maxTemp,
        dayPhrase: e.dayPhrase,
        nightPhrase: e.nightPhrase,
      ),
    )
        .toList();
  }


}


