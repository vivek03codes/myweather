import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myweather/bloc/weather/weather_bloc.dart';
import 'package:myweather/data/api/WeatherApi.dart';
import 'package:myweather/data/repository/WeatherRepository.dart';
import 'package:myweather/screens/home_screen.dart';
import 'package:myweather/screens/start_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WeatherBloc(WeatherRepository(WeatherApi())),
      child: MaterialApp(
        title: 'My Weather',
        debugShowCheckedModeBanner: false,
        routes: {
          "/": (context) => StartScreen(),
          "/home": (context) => HomeScreen()
        },
        initialRoute: "/",
      ),
    );
  }
}
