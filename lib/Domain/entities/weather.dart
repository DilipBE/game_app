class Weather {
  final String key;
  final String cityName;
  final String country;
  final String state;
  final double latitude;
  final double longitude;
  final String timeZone;

  const Weather({
    required this.key,
    required this.cityName,
    required this.country,
    required this.state,
    required this.latitude,
    required this.longitude,
    required this.timeZone,
  });
}
