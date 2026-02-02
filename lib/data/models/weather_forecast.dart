
class WeatherForecastModel {
  final String date;
  final double minTemp;
  final double maxTemp;
  final String dayPhrase;
  final String nightPhrase;

  WeatherForecastModel({
    required this.date,
    required this.minTemp,
    required this.maxTemp,
    required this.dayPhrase,
    required this.nightPhrase,
  });

  factory WeatherForecastModel.fromJson(Map<String, dynamic> json) {
    return WeatherForecastModel(
      date: json['Date'],
      minTemp: json['Temperature']['Minimum']['Value'].toDouble(),
      maxTemp: json['Temperature']['Maximum']['Value'].toDouble(),
      dayPhrase: json['Day']['IconPhrase'],
      nightPhrase: json['Night']['IconPhrase'],
    );
  }
}
