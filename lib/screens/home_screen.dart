import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myweather/bloc/weather/weather_bloc.dart';
import 'package:myweather/bloc/weather/weather_event.dart';
import 'package:myweather/bloc/weather/weather_state.dart';
import 'package:myweather/utils/MonthsUtil.dart';
import 'package:myweather/utils/TemperatureConverter.dart';

import '../customWidgets/WeatherHourCards.dart';
import '../utils/LocationUtil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final location = await getUserLocation();
      context.read<WeatherBloc>().add(FetchWeather("${location["lat"]}", "${location["lon"]}"));
    });
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF4A90E2),
              Color(0xFF50B5E9),
              Color(0xFF87CEEB),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        SizedBox(height: 20),

                        // Weather Illustration
                        Container(
                          width: 200,
                          height: 200,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(
                                Icons.wb_sunny,
                                size: 150,
                                color: Color(0xFFFDB813),
                              ),
                              Positioned(
                                bottom: 30,
                                right: 30,
                                child: Icon(
                                  Icons.cloud,
                                  size: 70,
                                  color: Colors.white.withValues(alpha: 0.8),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 20),

                        BlocBuilder<WeatherBloc, WeatherState>(builder: (context, state) {
                          if (state is WeatherLoading || state is WeatherInitial) {
                            return CircularProgressIndicator();
                          }

                          if (state is WeatherError) {
                            return Text(state.errorMsg);
                          }

                          if (state is WeatherSuccess) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                //Place
                                Text(
                                  "${state.weatherModel.name}",
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 10),
                                // Temperature
                                Text(
                                  "${state.weatherModel.main?.temp}°C",
                                  style: TextStyle(
                                    fontSize: 80,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.white,
                                  ),
                                ),

                                SizedBox(height: 10),

                                // Weather Description
                                Text(
                                  '${state.weatherModel.weather?.first.description}',
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),

                                SizedBox(height: 30),

                                // Max/Min Temperature Row
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Column(
                                      children: [
                                        Text(
                                          'Max',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.white70,
                                          ),
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          '${state.weatherModel.main?.tempMax}°C',
                                          style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 60),
                                    Column(
                                      children: [
                                        Text(
                                          'Min',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.white70,
                                          ),
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          '${state.weatherModel.main?.tempMin}°C',
                                          style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            );
                          }

                          return Text("Loading...");
                        }),
                        SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom Rounded Container
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Today with Date
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Today',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4A90E2),
                            ),
                          ),
                          Text(
                            '${DateTime.now().day} ${getMonth(DateTime.now().month)}',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      // Horizontal Weather List
                      BlocBuilder<WeatherBloc, WeatherState>(
                        builder: (context, state) {
                          if (state is WeatherInitial || state is WeatherLoading) {
                            return CircularProgressIndicator();
                          }

                          if (state is WeatherSuccess) {
                            return SizedBox(
                              height: 120.0,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                children: [
                                  WeatherHourCard(
                                    time: 'Wind',
                                    temperature: '${state.weatherModel.wind?.speed} m/s',
                                    icon: Icons.wind_power,
                                    iconColor: Colors.blue[400]!,
                                  ),
                                  WeatherHourCard(
                                    time: 'Pressure',
                                    temperature: '${state.weatherModel.main?.pressure} hPa',
                                    icon: Icons.compress,
                                    iconColor: Colors.grey[400]!,
                                  ),
                                  WeatherHourCard(
                                    time: 'Humidity',
                                    temperature: '${state.weatherModel.main?.humidity}%',
                                    icon: Icons.water_drop,
                                    iconColor: Colors.blue[400]!,
                                  ),
                                  WeatherHourCard(
                                    time: 'Visibility',
                                    temperature: '${state.weatherModel.visibility} m',
                                    icon: Icons.visibility,
                                    iconColor: Colors.grey[400]!,
                                  ),
                                  WeatherHourCard(
                                    time: 'Clouds',
                                    temperature: '${state.weatherModel.clouds?.all}%',
                                    icon: Icons.cloud,
                                    iconColor: Colors.grey[400]!,
                                  ),
                                ],
                              ),
                            );
                          }

                          if (state is WeatherError) {
                            return Text(state.errorMsg);
                          }

                          return const SizedBox.shrink();
                        } ,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}