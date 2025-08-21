import 'package:flutter/widgets.dart';

class Page3Provider extends ChangeNotifier {
  int count = 0;
  List items = [];
  List data = [];
  TextEditingController controller = TextEditingController(text: "Lahore");

  String selectedCity = "Lahore";

  addname() {
    data.add(controller.text);
    notifyListeners();
  }

  remove(int index) {
    data.removeAt(index);
    notifyListeners();
  }

  //   void setSelectedCity(String city) {
  //     selectedCity = city;
  //     notifyListeners();
  //   }
}
