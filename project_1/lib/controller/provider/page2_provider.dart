import 'package:flutter/material.dart';
import 'package:project_1/controller/api_manager.dart';
import 'package:project_1/model/weather_model.dart';

// import 'package:project_1/model/weather_model';

class Page2Provider extends ChangeNotifier {
  WeatherModel? weatherdata;

  TextEditingController controller = TextEditingController(text: 'lahore');

  // String city = "lahore";

  getCityWeather(String city,BuildContext context) async {
    String city = controller.text;

    final data = await ApiManager.getCityWeather(city);
    if (data != null) {
      weatherdata = data;
      notifyListeners();
    } else {
      final snackBar = SnackBar(content: Text('Some Network Error!'));
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  // String bottom = 'assets/images/trees.png';
  checkIcon(weather) {
    if (weather == null) {
      // bottom = 'assets/images/trees.png';
      return 'assets/images/clear.png';
    } else if (weather == 'rain') {
      // bottom = 'assets/images/treer.png';
      return 'assets/images/rain.png';
    } else if (weather == 'Clouds') {
      // bottom = 'assets/images/treec.png';
      return 'assets/images/clouds.png';
    } else if (weather == 'Sunny') {
      // bottom = 'assets/images/trees.png';
      return 'assets/images/clear.png';
    } else if (weather == 'thunderstorm') {
      // bottom = 'assets/images/trees.png';
      return 'assets/images/thunder.png';
    } else if (weather == 'smoke') {
      // bottom = 'assets/images/treesm.png';
      return 'assets/images/smoke.png';
    }
    return 'assets/images/clear.png';
  }
}


    // var url = Uri.parse(
    //   'https:api.openweathermap.org/data/2.5/weather?q=$city&appid=61a7f125e41c31aa1814568aeb0f81f8',
    // );