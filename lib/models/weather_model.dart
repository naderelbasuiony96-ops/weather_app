class WeatherModel {
  final String cityname;
  final DateTime data;
  final String image;
  final double temp;
  final double maxtemp;
  final double mintemp;
  final String condition;
  const WeatherModel({
    required this.cityname,
    required this.image,
    required this.temp,
    required this.maxtemp,
    required this.mintemp,
    required this.condition,
    required this.data,
  });
  factory WeatherModel.fromJson(json) {
    return WeatherModel(
      cityname: json['city']['name'],
      data: DateTime.parse(json['list'][0]['dt_txt']),
      temp: json['list'][0]['main']['temp'],
      maxtemp: json['list'][0]['main']['temp_max'],
      mintemp: json['list'][0]['main']['temp_min'],
      condition: json['list'][0]['weather'][0]['main'],
      image: json['list'][0]['weather'][0]['icon'],
    );
  }
}
