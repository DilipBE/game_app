import 'package:weather_flutter_app/Domain/entities/weather.dart';

class WeatherModel extends Weather {
  WeatherModel({
    required super.key,
    required super.cityName,
    required super.country,
    required super.state,
    required super.latitude,
    required super.longitude,
    required super.timeZone,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      key: json['Key'] ?? '',
      cityName: json['LocalizedName'] ?? '',
      country: json['Country']?['EnglishName'] ?? '',
      state: json['AdministrativeArea']?['EnglishName'] ?? '',
      latitude: (json['GeoPosition']?['Latitude'] ?? 0).toDouble(),
      longitude: (json['GeoPosition']?['Longitude'] ?? 0).toDouble(),
      timeZone: json['TimeZone']?['Name'] ?? '',
    );
  }

  static List<WeatherModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((e) => WeatherModel.fromJson(e)).toList();
  }
}
