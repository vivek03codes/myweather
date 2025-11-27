import 'package:myweather/model/weather_model.dart';
import '../api/WeatherApi.dart';

class WeatherRepository {
  final WeatherApi api;

  WeatherRepository(this.api);

  Future<WeatherModel> getWeather(String lat, String long) async {
    final data = await api.fetchWeather(lat, long);
    return WeatherModel.fromJson(data);
  }
}