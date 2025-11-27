class WeatherEvent {}

class FetchWeather extends WeatherEvent {
  final String latitude;
  final String longitude;

  FetchWeather(this.latitude, this.longitude);
}

