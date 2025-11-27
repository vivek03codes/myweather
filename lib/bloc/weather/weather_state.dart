import 'package:myweather/model/weather_model.dart';

class WeatherState {}

class WeatherInitial extends WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherSuccess extends WeatherState {
  final WeatherModel weatherModel;

  WeatherSuccess(this.weatherModel);
}

class WeatherError extends WeatherState {
  final String errorMsg;

  WeatherError(this.errorMsg);
}