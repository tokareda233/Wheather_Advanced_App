import 'package:flutter/foundation.dart';
import 'package:weather_app/Models/WheatherModels.dart';
import 'package:weather_app/Services/WeatherService.dart';

class Wheatherprovider extends ChangeNotifier {
WeatherModel? weatherModel;
getWheather(String cityName )async{
  weatherModel =await Weatherservice.getWheather(cityName);
  notifyListeners();
}
}