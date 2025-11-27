import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myweather/bloc/weather/weather_event.dart';
import 'package:myweather/bloc/weather/weather_state.dart';
import 'package:myweather/data/repository/WeatherRepository.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {

  final WeatherRepository repository;

  WeatherBloc(this.repository): super(WeatherInitial()) {
    on<FetchWeather>(_onFetchWeather);
  }

  Future<void> _onFetchWeather(FetchWeather event, Emitter<WeatherState> emit) async {
    try {
      emit(WeatherLoading());
      final weather = await repository.getWeather(event.latitude, event.longitude);
      emit(WeatherSuccess(weather));

    } catch (e) {
      emit(WeatherError("Unable to fetch weather"));
      if (kDebugMode) {
        print("Something went wrong >>>>> $e");
      }
    }
  }

}