import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:project_1/controller/api_endpoints.dart';
import 'package:project_1/controller/credentials.dart';
import 'package:project_1/model/weather_model.dart';
// import 'package:project_1/model/weather_model';


class ApiManager {
  static getCityWeather(city) async {
    try {
      Uri url = Uri.parse(
        '${ApiEndpoints.baseURL + ApiEndpoints.city + city}&appid=${Credentials.API_Key}',
      );
      final response = await http.get(url);
      print(url);
      if (response.statusCode == 200){
        var finalResponse = jsonDecode(response.body);
        final data = WeatherModel.fromJson(finalResponse);
        print('hello');
        return data;
      }
    } catch (e) {
      print(e);
    }
  }
}
