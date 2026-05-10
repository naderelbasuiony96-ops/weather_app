import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weatherdata_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weatherdata_cubit/get_weather_state.dart';
import 'package:weather_app/views/home_view.dart';

void main() {
  runApp(WeatherAPP());
}

class WeatherAPP extends StatelessWidget {
  const WeatherAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                primarySwatch: getThemeColor(
                  BlocProvider.of<GetWeatherCubit>(
                    context,
                  ).weatherModel?.condition,
                ),
              ),
              debugShowCheckedModeBanner: false,
              home: HomeweatherView(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.cyan;
  }
  if (condition == 'clear sky') {
    return Colors.orange;
  } else if (condition == 'few clouds' ||
      condition == 'scattered clouds' ||
      condition == 'broken clouds') {
    return Colors.blueGrey;
  } else if (condition == 'shower rain' || condition == 'rain') {
    return Colors.blue;
  } else if (condition == 'thunderstorm') {
    return Colors.deepPurple;
  } else if (condition == 'snow') {
    return Colors.lightBlue;
  } else if (condition == 'mist') {
    return Colors.grey;
  } else {
    return Colors.blue;
  }
}
