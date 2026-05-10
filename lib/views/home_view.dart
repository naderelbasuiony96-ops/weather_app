import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weatherdata_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weatherdata_cubit/get_weather_state.dart';
import 'package:weather_app/views/search_view.dart';
import 'package:weather_app/widgets/noweather_page.dart';
import 'package:weather_app/widgets/weather_details.dart';

class HomeweatherView extends StatelessWidget {
  const HomeweatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return SearchPage();
                  },
                ),
              );
            },
            icon: Icon(
              Icons.search,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
        backgroundColor: Color(0xff186FB4),
        elevation: 0,
        title: Text(
          'Weather App',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is InitialWeatherState) {
            return NoweatherData();
          } else if (state is WeatherDataState) {
            return WeatherDetails(weather: state.weatherModel);
          } else {
            return Text('sorry there was an error');
          }
        },
      ),
    );
  }
}
