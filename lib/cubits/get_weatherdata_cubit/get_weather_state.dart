import 'package:weather_app/models/weather_model.dart';

class WeatherState {}

class InitialWeatherState extends WeatherState {}

class WeatherDataState extends WeatherState {
  final WeatherModel weatherModel;

  WeatherDataState(this.weatherModel);
}

class WeatherFailureState extends WeatherState {
  final String errMessage;

  WeatherFailureState(this.errMessage);
}
